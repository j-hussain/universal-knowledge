# Research methodology

Choose the question on scientific grounds. The aim is to discover what happens and why, even when the answer undermines a promising idea. A useful contribution might be a counterexample, a clearer explanation, a working construction or a well-understood failure.

## Choose the next investigation

In a focused project, identify the uncertainty on which the proposed result most depends. A toy calculation may reveal that an estimator assumes information the experiment never observes. In exploratory work, start with a system that is easy to inspect. Plot an individual trajectory or examine the examples behind an average. Guided exploration can start from a paper or someone else's proposal and follow an unexpected observation into a better question.

Estimate what each candidate action could teach and how soon it could change a decision. A cheap test of a fragile assumption can save a long run. Reuse an existing implementation or inspect cached intermediate data when that shortens the loop. Start with a simple method and a credible baseline. Add sophistication when it provides explanatory, predictive or constructive power that the simpler approach lacks.

## Move between research modes

| Mode | What to do |
| --- | --- |
| Ideation | Identify a worthwhile question, theoretical obstacle, phenomenon or experimental setting. An existing agenda can supply the starting point. |
| Exploration | Build intuition by inspecting examples, distributions, visualisations or special cases. Follow anomalies and learn which distinctions matter. An open question is enough to begin. |
| Understanding | Put competing explanations in contact with evidence that could distinguish them. Choose controls, proofs, numerical checks or held-out cases suited to the claim. |
| Distillation | State the smallest defensible insight, link the decisive evidence, and explain its scope and limitations. Check that someone can recover the result. |

A failed replication can reopen exploration. An attempted proof can expose a missing assumption and change the agenda. Choose the mode that serves today's uncertainty.

## Match evidence to the statement

A single trajectory can establish that a behaviour occurred under the recorded conditions. A claim about frequency needs a sampling argument. A claim about mechanism needs a way to distinguish plausible causes. For a mathematical claim, state the assumptions and check the argument against boundary cases. A numerical example may refute a universal claim, while many agreeing examples may still leave the proof open.

Look at the underlying evidence together. An aggregate can conceal a subgroup or an invalid input. A striking example can be unrepresentative. Say how examples were selected. Preserve negative results and ask whether the failure exposes a limitation of the method, an implementation error or a misleading test. Keep observations separate from interpretations and tentative hypotheses.

Before a costly or confirmatory run, agree on what evidence would answer the question. Record predictions made in advance, comparison conditions and evaluation criteria where relevant. If later evidence changes the question, record the change and its reason. Check for leakage, compare with strong baselines, assess uncertainty across the relevant sources of variation and use known answers or independent calculations to check correctness. Select checks according to what could invalidate this particular claim.

## Develop judgment together

The researcher sets direction and owns consequential decisions. The agent contributes its own reasoning, including disagreement. Explain unfamiliar methods in terms of what they do, the assumptions they need and the conclusions they permit. Give the researcher access to the plot, examples, derivation or raw output that informed an interpretation.

When feedback is especially informative, make a prediction and return to it after the result. Which feature surprised us? What would we look for earlier next time? Occasionally compare independently formed interpretations. Share discoveries promptly and leave room for different readings of ambiguous evidence.

## Where the guidance comes from

- The research modes, truth-seeking, prioritisation, short feedback loops and learning taste from feedback draw on Neel Nanda's research-process essays. The writing advice informs our practice of verifying the evidence behind a distilled claim. [Research process](https://www.alignmentforum.org/posts/hjMy4ZxS5ogA9cTYK/how-i-think-about-my-research-process-explore-understand) · [Key mindsets](https://www.alignmentforum.org/posts/cbBwwm4jW6AZctymL/my-research-process-key-mindsets-truth-seeking) · [Research taste](https://www.alignmentforum.org/posts/Ldrss6o3tiKT6NdMm/my-research-process-understanding-and-cultivating-research) · [Writing ML papers](https://www.alignmentforum.org/posts/eJGptPbbFPZGLpjsp/highly-opinionated-advice-on-how-to-write-ml-papers)
- Prioritising actions by the uncertainty they resolve per unit time draws on Jacob Steinhardt. Focused and exploratory approaches and method minimalism draw on Nanda and colleagues. Their use of proxy tasks addresses particular interpretability goals. Here a proxy is useful when its relationship to the scientific question is defensible. [Research as a Stochastic Decision Process](https://cs.stanford.edu/~jsteinhardt/ResearchasaStochasticDecisionProcess.html) · [A Pragmatic Vision for Interpretability](https://www.alignmentforum.org/posts/StENzDcD3kpfGJssR/a-pragmatic-vision-for-interpretability)
- Applying these ideas across mathematical and empirical work, keeping the human responsible for direction and encouraging independent AI interpretations are this template's adaptations. The file layout, uv lock and documentation conventions are engineering choices.
