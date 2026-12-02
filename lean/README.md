# Prove a result from this paper

Read the [Hanna targets in Mathesis](https://mathesis-omega-research.apps.chrono-ai.fun/formalizations?view=list&q=Hanna)
to choose the result you want to help formalize. Each target explains the exact
statement and why its proof is useful.

1. Choose a ready target in `lean/targets.json`. Read its full statement, mathematical value and source, then the exact proposition in `lean/targets/TARGET_ID/Target.lean`.
2. Fork/clone this paper repository and use your editor or your own AI to complete `lean/proofs/TARGET_ID/Solution.lean` and optional helpers under `lean/proofs/TARGET_ID/Modules/`. Replace `TARGET_ID` with the exact registry key.
3. Open an ordinary pull request to this paper repository with only those changes. Read **Mathesis paper proof** on the current PR head and correct any rejection in the same PR.

The [proof-submission template](PROOF_SUBMISSION.md) gives the Git commands,
copyable AI task, PR checklist, proof example, meaningful failures and exact CI
and credit behavior. You can submit without a local Rust or Lean build; GitHub's
browser editor is optional. The [useful-proposition template](PROPOSITION.md)
gives owners a concrete statement/source/usefulness worksheet and admission
checklist.

The solution module is `Solution`. Import `Target`, then declare
`theorem wishpool_solution : wishpool_target_prop := by` with a complete proof,
or `theorem wishpool_disproof : ¬ wishpool_target_prop := by` with a complete
proof of the negation. A helper at `Modules/Helpers/Bounds.lean` is imported as
`Helpers.Bounds`. For an open question either direction can resolve the target.
A verified negation of a written result flags a source conflict. No `sorry`,
proof holes or new axioms may remain in a submitted proof.

See the short [Mathesis contribution guide](https://github.com/the-omega-institute/mathesis/blob/develop/docs/CONTRIBUTE.md#prove-a-target-in-its-paper-repository)
for the global task pool and the existing API alternative.
Paper proof PRs need no NyxID API token or shared-request registration. Mathesis
aggregates paper targets and existing requests in one task pool and leaderboard;
paper proof CI does not admit a proof to the optional Trureturing library.

For an optional local editor workspace, follow the
[pinned CLI setup](https://github.com/the-omega-institute/mathesis/blob/develop/sdk/proof-harness/README.md#optional-native-cli-for-paper-workspaces),
then run `mathesis-proof-harness paper-prepare . TARGET_ID` from the repository
root using that binary's full path if it is not on `PATH`. Preparation creates
`lean/.proof-work/TARGET_ID/` and preserves an existing solution. Keep the guides
in `lean/` open alongside that workspace. Its new starter
contains `sorry`; preparation is not proof acceptance. Edit the same proof and
helper files, rerun preparation after adding helper roots, and submit only those
files. Local compilation is optional and does not replace the PR check.

## Maintain the targets

Complete [PROPOSITION.md](PROPOSITION.md): bind the full definitions, quantifiers,
assumptions, conclusions, boundaries and concrete use to the real source commit,
member path, SHA-256 and exact location. Preserve the original proposal and
separate audit, admit them through protected owner maintenance, and preserve
pinned closed-Prop elaboration. A primary target is optional; multiple other
targets can remain open in the same paper. Dependency, source, target and workflow
updates use owner maintenance. Ordinary conforming proof PRs then need no repeated
mathematical approval.

Submit to [mathesis-papers/hanna-a381355](https://github.com/mathesis-papers/hanna-a381355),
base branch `main`. The repository already requires **Mathesis paper proof**.
Read that check on your PR's current revision; a successful proof retains its
original receipt and authorship. Automatic merge follows the existing protected
branch gates after evidence publication.
