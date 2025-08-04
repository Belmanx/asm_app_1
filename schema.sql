-- Tablas necesarias para ASM completa

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'captura', 'tuaf')),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE asm (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    nombre_institucion TEXT NOT NULL,
    descripcion_asm TEXT NOT NULL,
    compromiso TEXT NOT NULL,
    observaciones TEXT,
    estado VARCHAR(20) DEFAULT 'capturado',
    firmado BOOLEAN DEFAULT FALSE,
    pdf_path TEXT
);

CREATE TABLE seguimiento (
    id SERIAL PRIMARY KEY,
    asm_id INTEGER REFERENCES asm(id),
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    avance TEXT NOT NULL,
    observaciones TEXT
);
