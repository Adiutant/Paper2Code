# export GEMINI_API_KEY=""

GEMINI_VERSION="gemini-2.5-pro"

PAPER_NAME="Wifi"
PDF_PATH="../examples/Wifi.pdf" # .pdf
PDF_JSON_PATH="../examples/Wifi.json" # .json
PDF_JSON_CLEANED_PATH="../examples/Wifi_cleaned.json" # _cleaned.json
OUTPUT_DIR="../outputs/Wifi"
OUTPUT_REPO_DIR="../outputs/Wifi_repo"

mkdir -p $OUTPUT_DIR
mkdir -p $OUTPUT_REPO_DIR

echo $PAPER_NAME

echo "------- Preprocess -------"

python ../codes/0_pdf_process.py \
    --input_json_path ${PDF_JSON_PATH} \
    --output_json_path ${PDF_JSON_CLEANED_PATH} \


echo "------- PaperCoder with Gemini -------"

python ../codes/1_planning_gemini.py \
    --paper_name $PAPER_NAME \
    --gemini_version ${GEMINI_VERSION} \
    --pdf_json_path ${PDF_JSON_CLEANED_PATH} \
    --output_dir ${OUTPUT_DIR}


python ../codes/1.1_extract_config.py \
    --paper_name $PAPER_NAME \
    --output_dir ${OUTPUT_DIR}

cp -rp ${OUTPUT_DIR}/planning_config.yaml ${OUTPUT_REPO_DIR}/config.yaml

python ../codes/2_analyzing_gemini.py \
    --paper_name $PAPER_NAME \
    --gemini_version ${GEMINI_VERSION} \
    --pdf_json_path ${PDF_JSON_CLEANED_PATH} \
    --output_dir ${OUTPUT_DIR}

python ../codes/3_coding_gemini.py  \
    --paper_name $PAPER_NAME \
    --gemini_version ${GEMINI_VERSION} \
    --pdf_json_path ${PDF_JSON_CLEANED_PATH} \
    --output_dir ${OUTPUT_DIR} \
    --output_repo_dir ${OUTPUT_REPO_DIR} \
