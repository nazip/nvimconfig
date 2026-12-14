return {
  "h4kbas/neosql.nvim",
  config = function()
    require('neosql').setup({
      bindings = {
        query = {
          execute = "<CR>",
          focus_result = "e",
          focus_table_list = "t",
        },
        result = {
          edit_cell = "e",
          insert_row = "i",
          delete_row = "dd",
          apply_changes = "a",
          undo_table_changes = "c",
          undo_cell_change = "u",
          undo_row_changes = "U",
          export = "s",
          focus_query = "q",
          focus_table_list = "t",
        },
        table_list = {
          select_table = "<CR>",
          insert_template = "i",
          select_template = "s",
          update_template = "u",
          delete_template = "d",
          edit_table_properties = "e",
          focus_query = "q",
        },
      }
    })
  end
}
