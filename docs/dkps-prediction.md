# DKPS Prediction: One Instance

How to predict a **target model's** score from its responses, given a pool of
**source models** with responses *and* known scores.

This documents the path traced through
[`run_dkps.py`](../examples/helm/run_dkps.py) →
[`runners/dkps.py`](../examples/helm/runners/dkps.py) →
[`dkps/dkps.py`](../dkps/dkps.py).

## What you must supply

For a single prediction of one target model's score:

| Input | What it is | Used for |
|---|---|---|
| **Target model responses** | the target model's responses to N queries | embedded → its DKPS coordinate (predict *from*) |
| **Source model responses** | each source model's responses to the **same N queries** | embedded → DKPS coordinates = training features |
| **Source model scores** | one scalar score per source model (e.g. mean accuracy) | regression targets `y_train` |

Key points:

- The **target model's score is *not* needed** to predict — it is only kept as
  `y_act` for evaluation (`runners/dkps.py`). The target's *responses* are
  required, and they participate in building the space (DKPS is transductive —
  see step 3 below).
- **Hard constraint:** every model (target + sources) must answer the **exact
  same, aligned set of queries** (`instance_id`s in the same order), and all
  responses must be embedded with the **same embedder** so every model's array
  has identical shape `(n_queries, embedding_dim)`. Asserted in
  `examples/helm/utils.py` and `dkps/dkps.py`.

## The algorithm for one prediction

1. **Embed every response.** Each `(model, query)` response → one embedding
   vector via `embed_api` (Google/Jina/OpenAI/etc.), or `onehot` for
   multiple-choice / classification tasks.
2. **Build the embedding dict** (`make_embedding_dict`):
   `{model: array(n_queries, 1, embedding_dim)}` for the target + chosen
   sources. The middle axis is `n_replicates` (=1 when there is one response per
   query).
3. **Fit the Data Kernel Perspective Space** on `{sources ∪ target}` *together*:
   - aggregate replicates → `X` of shape `(n_models, n_queries, embedding_dim)`
   - flatten → `(n_models, n_queries·embedding_dim)`
   - pairwise **Euclidean distance matrix between models**, divided by
     `√n_queries`, symmetrized
   - **Classical MDS** on that distance matrix → an 8-dim coordinate `P[m]` per
     model (`n_components_cmds=8`)
4. **Train a LinearRegression** on the sources: `X_train = [P[m] for m in
   sources]`, `y_train = [score[m] for m in sources]`.
5. **Predict** `y_pred = lr.predict(P[target_model])`, then clip to `[0, 1]`.

## Minimal example — text embeddings (API)

```python
import numpy as np
from sklearn.linear_model import LinearRegression
from dkps.embed import embed_api
from dkps.dkps import DataKernelPerspectiveSpace as DKPS

# responses[model] = list of N response strings (SAME N queries, same order, every model)
# scores[m]        = scalar score, for SOURCE models only
target_model  = "..."
source_models = [...]

# embed -> {model: (n_queries, 1, embedding_dim)}
emb = {}
for m in source_models + [target_model]:
    e = embed_api(provider="google", input_strs=[str(r) for r in responses[m]])
    emb[m] = np.array(e)[:, None]          # add replicate axis

# fit DKPS on sources + target together (transductive)
P = DKPS(n_components_cmds=8).fit_transform(emb, return_dict=True)

# regress score on DKPS coords of sources, predict target
lr = LinearRegression().fit(
    np.vstack([P[m] for m in source_models]),
    np.array([scores[m] for m in source_models]),
)
y_pred = float(np.clip(lr.predict(P[target_model][None])[0], 0, 1))
```

## Minimal example — one-hot embeddings (no API)

For categorical / closed-form answers (multiple choice, classification), replace
the embedder with a local one-hot encoding. Each response maps to a one-hot
vector of length = number of answer choices; any out-of-vocabulary response
becomes all-zeros. Everything downstream is identical.

```python
import numpy as np
from sklearn.linear_model import LinearRegression
from dkps.dkps import DataKernelPerspectiveSpace as DKPS

# responses[model] = list of N categorical responses (SAME N queries, same order, every model)
# scores[m]        = scalar score, for SOURCE models only
target_model  = "..."
source_models = [...]

# Fixed choice set -> one-hot dimension. e.g. med_qa: {'A':0,'B':1,'C':2,'D':3}
labels = {'A': 0, 'B': 1, 'C': 2, 'D': 3}
dim    = len(labels)

def onehot(resps):
    out = np.zeros((len(resps), dim))
    for i, r in enumerate(resps):
        if r in labels:                 # out-of-vocab responses stay all-zero
            out[i, labels[r]] = 1
    return out

# build {model: (n_queries, 1, embedding_dim)}  -- one-hot replaces embed_api
emb = {m: onehot(responses[m])[:, None] for m in source_models + [target_model]}

# fit DKPS on sources + target together (transductive)
P = DKPS(n_components_cmds=8).fit_transform(emb, return_dict=True)

# regress score on DKPS coords of sources, predict target
lr = LinearRegression().fit(
    np.vstack([P[m] for m in source_models]),
    np.array([scores[m] for m in source_models]),
)
y_pred = float(np.clip(lr.predict(P[target_model][None])[0], 0, 1))
```

## Practical minimums & gotchas

- **Enough source models.** Classical MDS + 8-dim linear regression needs more
  source models than dimensions — realistically ≥10 (the paper sweeps
  `n_models ∈ {20, 50, all}`). Too few sources → degenerate fit.
- **`n_queries` can be small** (the harness samples down to 2, 4, 8, …); the
  distance is `√n_queries`-normalized so it is comparable across sample sizes.
- **Embedding API keys** (text version): `GEMINI_API_KEY` (Google),
  `JINA_API_KEY`, `OPENROUTER_API_KEY`, etc. Embeddings are disk-cached under
  `.cache/embed/<provider>/`.
- **One-hot specifics:**
  - Build `labels` from the **full choice set**, not one model's responses, or
    different models get different `dim` and the *all arrays must have the same
    shape* assert fails. Define it from the task (the MC options, the N classes),
    or from `sorted(set(all responses across all models))`.
  - Integer-class responses work the same way: `out[i, r] = 1`, `dim = n_levels`.
  - One-hot only makes sense for categorical answers — free-text outputs (MATH,
    WMT) still need a real embedder.
- **Dependencies:** `numpy`, `scikit-learn`, `graspologic` (Classical MDS),
  `scipy`.

## In short

**N aligned responses from the target + N aligned responses from each source +
one score per source** → embed → DKPS (MDS over inter-model distances) → linear
regression → predicted target score.
