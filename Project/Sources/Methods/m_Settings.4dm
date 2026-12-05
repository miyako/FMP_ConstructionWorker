// menu bar: 自社設定
// Runs in the frontmost window's process (or idle process 1): open the
// window directly, never through CALL WORKER(1; …) -- see m_WorkerList.
// Blocking here is safe: a modal settings form on top of the current form,
// or a modal form in idle process 1 (its menu loop keeps handling menus).

OpenWindow("Settings"; "自社設定"; New object(); True)
