from fastapi import FastAPI
from transformers import pipeline


#Let's Create a FASTAPI App Instance

app= FastAPI()

pipe = pipeline("text2text-generation", model="google/flan-t5-small")


@app.get("/")

def home():
    return {"message":"Hello World!!!"}

@app.get("/generate")
def generate(text:str):
    #use pipeline to generate text from give input text
    output = pipe(text)
    
    ##return the generate text in json response
    return {"output": output[0]['generated_text']}




