// menu bar: 作業員名簿 — the printable roster (FileMaker layout 作業員名簿).
// Runs in the frontmost window's process (or idle process 1): open the
// window directly, never through CALL WORKER(1; …) -- see m_WorkerList.

OpenWindow("Roster"; "作業員名簿"; New object(); False)
