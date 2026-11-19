-- use ':hi' or ':Telescope highlights' to see the defined colors

-- STFO: hello wold something

-- PERF:

-- DECISION: this is something i did
-- this is how we do things now!

-- DISHONEST: calling global stuff

-- normal comment
--  TASKLIST: [3/3]
-- ✔ do this thing
-- ✔ do this other thing
-- ✔ do tihs third thing
-- DISHONEST: blablabla
-- CLEANUP:

-- OPT: do something else
require("todo-comments").setup({
    keywords = {
        STFO = { icon = "", color = "stfo" },
        DECISION = { icon = "", color = "dec" },
        OPT = { icon = "", color = "opt" },
        TASKLIST = { icon = "✔", color = "tasks" },
        DISHONEST = { color = "dish" },
        CLEANUP = { color = "clean" }
    },
    colors = {
        stfo = { "@keyword", "#cccccc" },
        dec = { "#cc9966", "#c68c53" },
        opt = { "@label" },
        tasks = { "#75a3a3" },
        dish = { "@markup.list.unchecked.markdown" }, -- light red
        clean = { "@Constant" },                      -- light red
    }
});
