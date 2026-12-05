# Database Audit Report - Agricultural Expert

## 1. Existing Schema Analysis (Version 1.0)
The initial schema was a basic prototype implementation with the following characteristics:

### Tables Identified:
- `plant_categories`, `plants`
- `disease_categories`, `diseases`
- `symptoms`, `disease_symptoms` (N:M)
- `causes`, `disease_causes` (N:M)
- `treatments`, `disease_treatments` (N:M)
- `prevention_methods`, `disease_prevention` (N:M)
- `pesticides`, `disease_pesticides` (N:M)
- `disease_images`, `sources`, `disease_sources` (N:M)
- `diagnosis_history`, `diagnosis_predictions`
- `favorites`, `ai_model_metadata`

### Identified Issues:
1. **Denormalization of Translations**: Language-specific strings (`name_en`, `name_ar`) were stored directly in the entity tables. This limits scaling to additional languages and leads to wide tables.
2. **Limited Domain Depth**: Missing entities for plant varieties, growth stages, plant parts, and pathogens.
3. **Incomplete Media Management**: Image paths were scattered across `plants` and `disease_images` without a centralized media registry.
4. **Minimal AI Metadata**: No mapping between model class indices and the disease knowledge base.
5. **No User/Role System**: Lacked multi-user support or administrative audit logs.
6. **No Chatbot Support**: No persistence for the agricultural assistant conversations.

---

## 2. Proposed Architecture (Version 2.0)
The new architecture implements a fully normalized, relational design supporting multilingual data and advanced agricultural concepts.

### Key Enhancements:
- **Dedicated Translation Tables**: All user-facing text moved to `*_translations` tables.
- **Pathogen Tracking**: New `pathogens` table to categorize disease agents (Fungal, Bacterial, etc.).
- **Centralized Media**: `media_files` table with metadata (MIME, size, dimensions).
- **AI Session Management**: Improved `diagnosis_sessions` and mapping via `ai_model_classes`.
- **Administrative Audit**: `content_audit_logs` for tracking changes.
- **Relational Integrity**: Strict foreign keys with `ON DELETE CASCADE` or `SET NULL` as appropriate.
- **Performance**: Strategic indexing on search fields and foreign keys.
