-- Add new columns to cancer_cases
ALTER TABLE public.cancer_cases
  ADD COLUMN IF NOT EXISTS categorie_tumeur text DEFAULT 'solide',
  ADD COLUMN IF NOT EXISTS antecedents text[] DEFAULT '{}'::text[],
  ADD COLUMN IF NOT EXISTS comorbidites text[] DEFAULT '{}'::text[],
  ADD COLUMN IF NOT EXISTS effets_indesirables_graves text[] DEFAULT '{}'::text[],
  ADD COLUMN IF NOT EXISTS hemopathy_diagnostic text,
  ADD COLUMN IF NOT EXISTS hemopathy_exams jsonb DEFAULT '{}'::jsonb;

-- Seed form_config with hemopathy diagnostics
INSERT INTO public.form_config (category, label, value, sort_order, is_active) VALUES
  ('hemopathy_diagnostic', 'Lymphome non Hodgkinien', 'LNH', 1, true),
  ('hemopathy_diagnostic', 'Lymphome de Hodgkin', 'LH', 2, true),
  ('hemopathy_diagnostic', 'Myélome (Maladie de Kahler)', 'MM', 3, true),
  ('hemopathy_diagnostic', 'Leucémie Lymphoïde Chronique', 'LLC', 4, true),
  ('hemopathy_diagnostic', 'Leucémie Myéloïde Chronique', 'LMC', 5, true),
  ('hemopathy_diagnostic', 'Leucémie Aiguë Myéloïde', 'LAM', 6, true),
  ('hemopathy_diagnostic', 'Leucémie Aiguë Lymphoïde', 'LAL', 7, true),
  ('hemopathy_diagnostic', 'Polyglobulie de Vaquez', 'PV', 8, true),
  ('hemopathy_diagnostic', 'Thrombocytémie essentielle', 'TE', 9, true),
  ('hemopathy_diagnostic', 'Myélofibrose primitive', 'MFP', 10, true),
  ('hemopathy_diagnostic', 'Syndrome myéloprolifératif inclassable', 'SMP-I', 11, true),
  ('hemopathy_diagnostic', 'Syndromes myélodysplasiques', 'SMD', 12, true),
  ('hemopathy_diagnostic', 'Maladie de Waldenström', 'MW', 13, true),
  ('hemopathy_diagnostic', 'Leucémie à Tricholeucocytes', 'LT', 14, true)
ON CONFLICT DO NOTHING;

-- Seed antecedents (ICD-10)
INSERT INTO public.form_config (category, label, value, sort_order, is_active) VALUES
  ('antecedent', 'Hypertension artérielle', 'I10', 1, true),
  ('antecedent', 'Diabète type 2', 'E11', 2, true),
  ('antecedent', 'Diabète type 1', 'E10', 3, true),
  ('antecedent', 'Infarctus du myocarde', 'I21', 4, true),
  ('antecedent', 'AVC', 'I64', 5, true),
  ('antecedent', 'Asthme', 'J45', 6, true),
  ('antecedent', 'BPCO', 'J44', 7, true),
  ('antecedent', 'Insuffisance rénale chronique', 'N18', 8, true),
  ('antecedent', 'Insuffisance cardiaque', 'I50', 9, true),
  ('antecedent', 'Hépatite virale B', 'B18.1', 10, true),
  ('antecedent', 'Hépatite virale C', 'B18.2', 11, true),
  ('antecedent', 'VIH', 'B20', 12, true),
  ('antecedent', 'Tuberculose', 'A15', 13, true),
  ('antecedent', 'Antécédent familial de cancer', 'Z80', 14, true),
  ('antecedent', 'Cancer antérieur', 'Z85', 15, true)
ON CONFLICT DO NOTHING;

-- Seed comorbidites (ICD-10)
INSERT INTO public.form_config (category, label, value, sort_order, is_active) VALUES
  ('comorbidite', 'Obésité', 'E66', 1, true),
  ('comorbidite', 'Dyslipidémie', 'E78', 2, true),
  ('comorbidite', 'Anémie', 'D64', 3, true),
  ('comorbidite', 'Dépression', 'F32', 4, true),
  ('comorbidite', 'Hypothyroïdie', 'E03', 5, true),
  ('comorbidite', 'Hyperthyroïdie', 'E05', 6, true),
  ('comorbidite', 'Cirrhose hépatique', 'K74', 7, true),
  ('comorbidite', 'Arthrose', 'M19', 8, true),
  ('comorbidite', 'Ostéoporose', 'M81', 9, true),
  ('comorbidite', 'Fibrillation auriculaire', 'I48', 10, true),
  ('comorbidite', 'Démence', 'F03', 11, true),
  ('comorbidite', 'Maladie de Parkinson', 'G20', 12, true)
ON CONFLICT DO NOTHING;

-- Seed effets indesirables graves (CTCAE grade 3-4)
INSERT INTO public.form_config (category, label, value, sort_order, is_active) VALUES
  ('effet_indesirable_grave', 'Neutropénie fébrile', 'CTCAE-NF', 1, true),
  ('effet_indesirable_grave', 'Thrombopénie grave', 'CTCAE-TH', 2, true),
  ('effet_indesirable_grave', 'Anémie grade 3-4', 'CTCAE-AN', 3, true),
  ('effet_indesirable_grave', 'Mucite grade 3-4', 'CTCAE-MU', 4, true),
  ('effet_indesirable_grave', 'Diarrhée grade 3-4', 'CTCAE-DI', 5, true),
  ('effet_indesirable_grave', 'Vomissements grade 3-4', 'CTCAE-VO', 6, true),
  ('effet_indesirable_grave', 'Toxicité hépatique', 'CTCAE-HE', 7, true),
  ('effet_indesirable_grave', 'Toxicité rénale', 'CTCAE-RE', 8, true),
  ('effet_indesirable_grave', 'Toxicité cardiaque', 'CTCAE-CA', 9, true),
  ('effet_indesirable_grave', 'Neuropathie périphérique', 'CTCAE-NE', 10, true),
  ('effet_indesirable_grave', 'Réaction allergique grave', 'CTCAE-AL', 11, true),
  ('effet_indesirable_grave', 'Syndrome de lyse tumorale', 'CTCAE-LY', 12, true),
  ('effet_indesirable_grave', 'Sepsis', 'CTCAE-SE', 13, true),
  ('effet_indesirable_grave', 'Pneumopathie médicamenteuse', 'CTCAE-PN', 14, true),
  ('effet_indesirable_grave', 'Thromboembolie veineuse', 'CTCAE-TE', 15, true)
ON CONFLICT DO NOTHING;