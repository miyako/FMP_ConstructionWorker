// menu bar: 現場一覧
// Runs in the frontmost window's process (or idle process 1): open the
// window directly, never through CALL WORKER(1; …) -- see m_WorkerList.

OpenWindow("SiteList"; "現場一覧"; New object(); False)
