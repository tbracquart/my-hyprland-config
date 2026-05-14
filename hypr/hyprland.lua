-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")

------------------
---- MONITORS ----
------------------

require("config.monitors")

---------------------
---- MY PROGRAMS ----
---------------------

require("config.programs")

-------------------
---- AUTOSTART ----
-------------------

require("config.autostart")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

require("config.environment")

-----------------------
----- PERMISSIONS -----
-----------------------

require("config.permissions")

-----------------------
---- LOOK AND FEEL ----
-----------------------

require("config.look&feel")

----------------
----  MISC  ----
----------------

require("config.misc")

---------------
---- INPUT ----
---------------

require("config.input")

---------------------
---- KEYBINDINGS ----
---------------------

require("config.keybindings")

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

require("config.windows&workspaces")
