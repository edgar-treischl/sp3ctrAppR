#' Get a DuckDB table
#'
#' @param table Table name
#'
#' @returns A data frame containing the requested table.
#' @export
#'
duckdb_table <- function(table = c("pointers", "columns", "global_data", "pipes"),
                         name = NULL) {
  rlang::arg_match(table)
  db_path <- here::here("data", "meta.duckdb")
  con <- DBI::dbConnect(duckdb::duckdb(), dbdir = db_path, read_only = TRUE)

  data <- DBI::dbReadTable(con, table)
  on.exit(DBI::dbDisconnect(con, shutdown = TRUE))
  return(data)

}

# df <- duckdb_table(table = "columns", name = "penguins")
# df



#For switching from duckdb to json for front-end consumption
# df <- duckdb_table(table = "columns", name = "penguins")
#
# # Convert rows to list, including optional fields if present
# penguins_list <- apply(df, 1, function(row) {
#   row_list <- list(
#     version = row["version"],
#     column_name = row["column_name"],
#     label = row["label"],
#     type = row["type"]
#   )
#
#   # Add levels and description if they exist
#   if (!is.null(row["levels"])) row_list$levels <- row["levels"]
#   if (!is.null(row["description"])) row_list$description <- row["description"]
#
#   row_list
# })
#
# # Wrap by table name
# meta_json <- list(
#   penguins = penguins_list
# )
#
# # Write to JSON file
# json_path <- "meta.json"  # adjust path for your front-end
# jsonlite::write_json(meta_json, path = json_path, pretty = TRUE, auto_unbox = TRUE)






# library(fs)
#
# cache_dir <- "cache"
# dir_create(cache_dir)  # make sure it's there, even though it's mounted
#
# remote_url <- "https://your-host/meta.duckdb"
# remote_sha_url <- "https://your-host/meta.duckdb.sha256"
#
# local_db <- path(cache_dir, "meta.duckdb")
# local_sha <- path(cache_dir, "meta.duckdb.sha256")
#
# remote_hash <- readLines(remote_sha_url)
# local_hash <- if (file_exists(local_sha)) readLines(local_sha) else ""
#
# if (!identical(remote_hash, local_hash)) {
#   message("🔄 Downloading updated meta.duckdb...")
#   download.file(remote_url, local_db, mode = "wb")
#   writeLines(remote_hash, local_sha)
# } else {
#   message("✅ meta.duckdb is already up-to-date.")
# }
#
# # Connect and proceed
# con <- DBI::dbConnect(duckdb::duckdb(), dbdir = local_db, read_only = TRUE)
