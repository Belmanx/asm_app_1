-- Usuarios iniciales (con hashes)

INSERT INTO users (username, password_hash, role) VALUES
('admin1',   'scrypt:32768:8:1$eGDXV7F4wNjyaha4$a4dcba590dd8de4fec26c861cec777bf5f2ce7ae766db2c515f942be496f3a0351723c851501c8857aae00e016632ceb8e9d77f2dd6861b6531c6ff4b5b475f7', 'admin'),
('captura1', 'scrypt:32768:8:1$Uk8zh9R0NkjmDvb8$f446ab66d641f00e0d89c2d5c5e4b22252fdeed51d29c09cebb87313f35b12ac740429e800203b3c2627763a9789a65d2dd399a5e4d0854a4e9eaa68c941ea19', 'captura'),
('tuaf1',    'scrypt:32768:8:1$XSgqxFOGSdtnuLnZ$56f82184db53c5ca9f47ff2602736d78617d0a9dcfaafce1f99cf222bbb0cf435c2f8fcae4f9fdbf1e52a7388aab57fb0cb29752402d66f72b4979e7f1cfca85', 'tuaf');
