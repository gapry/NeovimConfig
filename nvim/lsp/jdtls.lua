local java_home = vim.fn.readfile(vim.env.HOME .. "/.local/state/coursier/java_home")[1]

return {
  settings = {
    java = {
      configuration = {
        runtimes = {
          {
            name = "JavaSE-25",
            path = java_home,
            default = true,
          },
        },
      },
      project = {
        referencedLibraries = {
          vim.fn.expand("~/lib/java/lift/stdlib.jar"),
          vim.fn.expand("~/lib/java/lift/introcs.jar"),
          vim.fn.expand("~/lib/java/lift/algs4.jar"),
        },
      },
    },
  },
}
