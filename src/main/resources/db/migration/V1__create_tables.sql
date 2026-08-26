-- =============================================================================
-- Migration V1: Criação das tabelas iniciais (rural_property e credit_proposal)
-- Projeto: Silvopastoral Credit API
-- =============================================================================

-- 1. Tabela de Propriedades Rurais
CREATE TABLE rural_property (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    car_number VARCHAR(60) NOT NULL UNIQUE,
    property_name VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(2) NOT NULL,
    total_area_hectares NUMERIC(12, 4) NOT NULL,
    legal_reserve_area_hectares NUMERIC(12, 4) NOT NULL,
    app_area_hectares NUMERIC(12, 4) NOT NULL,
    reforestation_area_hectares NUMERIC(12, 4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE,
    
    CONSTRAINT chk_total_area_positive CHECK (total_area_hectares > 0),
    CONSTRAINT chk_preservation_areas CHECK (
        (legal_reserve_area_hectares + app_area_hectares + reforestation_area_hectares) <= total_area_hectares
    )
);

-- 2. Tabela de Propostas de Crédito Rurais
CREATE TABLE credit_proposal (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    property_id BIGINT NOT NULL,
    requested_amount NUMERIC(15, 2) NOT NULL,
    term_months INT NOT NULL,
    grace_period_months INT NOT NULL DEFAULT 0,
    interest_rate_annual NUMERIC(5, 2) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    rejection_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE,
    
    CONSTRAINT fk_credit_proposal_property FOREIGN KEY (property_id) REFERENCES rural_property(id) ON DELETE RESTRICT,
    CONSTRAINT chk_requested_amount_positive CHECK (requested_amount > 0),
    CONSTRAINT chk_term_months_positive CHECK (term_months > 0),
    CONSTRAINT chk_grace_period_valid CHECK (grace_period_months >= 0 AND grace_period_months < term_months),
    CONSTRAINT chk_status_valid CHECK (status IN ('PENDING', 'UNDER_ANALYSIS', 'APPROVED', 'REJECTED', 'CANCELED'))
);

-- Índices para otimização de consultas
CREATE INDEX idx_rural_property_car ON rural_property(car_number);
CREATE INDEX idx_credit_proposal_property ON credit_proposal(property_id);
CREATE INDEX idx_credit_proposal_status ON credit_proposal(status);
