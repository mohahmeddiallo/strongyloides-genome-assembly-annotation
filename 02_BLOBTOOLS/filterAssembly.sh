blobtools view --local m84105_241023_124814_s4.202197_1.7_7/m84105_241023_124814_s4.202197_1.7_7.blobdir

# Export the selections in json format from the interactive view
# STEPS
# List(Menu) -> current -> report -> Full List

blobtools filter \
	--json m84105_241023_124814_s4.202197_1.7_7/m84105_241023_124814_s4.202197_1.7_7.blobdir.current.json \
	--fasta fasta/dm84105_241023_124814_s4.202197_1.7_7.bp.p_ctg.fa \
	m84105_241023_124814_s4.202197_1.7_7/m84105_241023_124814_s4.202197_1.7_7.blobdir

