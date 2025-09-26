/*Develop a query to explore the different relationships between age, gender, medication prescribed and
blood sugar control among diabetic patients who had a Fasting Blood Sugar test*/

SELECT
p.patient_id,
patient_name,
gender,
DATEDIFF(year, p.date_of_birth, getdate()) AS age,
lr.result_value AS fasting_blood_sugar,
medication_prescribed,
test_date,
ov.diagnosis AS diabetes_status
FROM
[Healthcare_Database].[dbo].[Patients] AS p
INNER JOIN [Healthcare_Database].[dbo].[Outpatient Visits] AS ov
ON p.patient_id = ov.patient_id
INNER JOIN [Healthcare_Database].[dbo].[Lab Results] AS lr ON ov.visit_id = lr.visit_id
WHERE 
ov.diagnosis = 'diabetes' AND lr.test_name = 'Fasting Blood Sugar'