-- Allow medecin/admin to delete patients and related records

CREATE POLICY "Medecin can delete patients"
ON public.patients
FOR DELETE TO authenticated
USING (public.has_role(auth.uid(), 'medecin') OR public.has_role(auth.uid(), 'admin'));

CREATE POLICY "Medecin can delete cases"
ON public.cancer_cases
FOR DELETE TO authenticated
USING (public.has_role(auth.uid(), 'medecin') OR public.has_role(auth.uid(), 'admin'));

CREATE POLICY "Medecin can delete rechutes"
ON public.cancer_rechutes
FOR DELETE TO authenticated
USING (has_role(auth.uid(), 'medecin'::app_role) OR has_role(auth.uid(), 'admin'::app_role));

CREATE POLICY "Medecin can delete traitements"
ON public.traitements
FOR DELETE TO authenticated
USING (has_role(auth.uid(), 'medecin'::app_role) OR has_role(auth.uid(), 'admin'::app_role));

CREATE POLICY "Medecin can delete patient files"
ON public.patient_files
FOR DELETE TO authenticated
USING (has_role(auth.uid(), 'medecin'::app_role) OR has_role(auth.uid(), 'admin'::app_role));

CREATE POLICY "Medecin can delete patient file objects"
ON storage.objects
FOR DELETE
USING (bucket_id = 'patient-files' AND (has_role(auth.uid(), 'medecin'::app_role) OR has_role(auth.uid(), 'admin'::app_role)));
