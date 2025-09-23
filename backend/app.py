from fastapi import FastAPI, UploadFile, File
from typing import Annotated
import torch
import json
import tempfile

from config import emotion_labels, entity_labels, emotion_model, entity_model, bert_tokenizer, whisper_pipeline

app = FastAPI()

@app.get("/")
def home():
    return "Hello world"
    

@app.post("/journal/text")
def text_journal(text: str):
    inputs = bert_tokenizer(text, return_tensors="pt")

    # Predict
    with torch.no_grad():
        bert_outputs = emotion_model(**inputs)
        ner_outputs = entity_model.predict_entities(text, entity_labels)
        probs = torch.sigmoid(bert_outputs.logits).squeeze(0)  # Convert logits to probabilities using sigmoid function and squeeze to only one dim
    
    # Get top 5 predictions(emotions)
    top5_indices = torch.argsort(probs, descending=True)[:5]  # Get indices of top 5 labels
    top5_labels = [emotion_labels[i] for i in top5_indices]
    top5_probs = [probs[i].item() for i in top5_indices] #convert probs to float

    emotions = {}
    for label, prob in zip(top5_labels, top5_probs):
        emotions[label] = prob
    
    return {"emotions":emotions, "entities":ner_outputs}

@app.post("/journal/voice")
def voice_journal(audio: UploadFile = File(...)):
    with tempfile.NamedTemporaryFile(delete=False, suffix=".wav") as tmp:
        tmp.write(audio.file.read())  # save file contents
        tmp_path = tmp.name

    result = whisper_pipeline(tmp_path)
    text = result["text"]

    result = text_journal(text)

    return result