CREATE TABLE IF NOT EXISTS project (

    project_id TEXT PRIMARY KEY, -- PRIMARY KEY ID FOR THE PROJECT(USES UUID)
    project_name  TEXT NOT NULL,
    project_path TEXT NOT NULL, -- USED TO IDENTIFY THE PROJECT WHEN INITIALIZED
    created_at TEXT NOT NULL,    
    updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS app_files (

    files_id TEXT PRIMARY KEY, -- PRIMARY ID FOR THE FILE CREATED IN THE APP
    project_id TEXT NOT NULL, -- PARENT ID 
    files_name TEXT NOT NULL,
    created_at TEXT NOT NULL,

    FOREIGN KEY (project_id) REFERENCES project(project_id) ON DELETE CASCADE,

    UNIQUE (project_id, files_name), --PREVENTS FROM CREATING TWO FILES WITH THE SAME NAME IN A PROJECT

    UNIQUE (files_id,project_id) -- ENFORCES CORRECT PROJECT/FILE RELATIONSHIP
);

CREATE TABLE IF NOT EXISTS errors (

    errors_id TEXT PRIMARY KEY,
    project_id TEXT NOT NULL,
    files_id TEXT NOT NULL,

    errors_message TEXT,
    traceback_message TEXT,
    command TEXT,
    exit_code INTEGER,
    status TEXT NOT NULL DEFAULT "open",
    detection_time TEXT,
    resolution_time TEXT,

    FOREIGN KEY (project_id, files_id) REFERENCES app_files(project_id,files_id) ON DELETE CASCADE,

    CHECK (status IN ("open","investigating","solved"))

);