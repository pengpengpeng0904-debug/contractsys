CREATE TABLE IF NOT EXISTS ct_contract (
    id BIGSERIAL PRIMARY KEY,
    contract_no VARCHAR(64) NOT NULL UNIQUE,
    contract_name VARCHAR(255) NOT NULL,
    counterparty VARCHAR(255) NOT NULL,
    amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    sign_date DATE,
    effective_date DATE,
    expire_date DATE,
    status VARCHAR(32) NOT NULL DEFAULT 'DRAFT',
    owner_name VARCHAR(64) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ct_contract_file (
    id BIGSERIAL PRIMARY KEY,
    contract_id BIGINT NOT NULL REFERENCES ct_contract(id),
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(512) NOT NULL,
    file_size BIGINT NOT NULL,
    version_no INTEGER NOT NULL DEFAULT 1,
    uploaded_by VARCHAR(64) NOT NULL,
    uploaded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS wf_task (
    id BIGSERIAL PRIMARY KEY,
    contract_id BIGINT NOT NULL REFERENCES ct_contract(id),
    task_name VARCHAR(128) NOT NULL,
    assignee VARCHAR(64),
    task_status VARCHAR(32) NOT NULL DEFAULT 'PENDING',
    comment TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP
);
