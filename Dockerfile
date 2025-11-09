# Use the official Python 3.9 Image

FROM python:3.9

#set the working directory to /cpde
WORKDIR /code

#copy the current directory contents in the container at /code
COPY ./requirements.txt /code/requirements.txt


##Install the requirments.txt

RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt


#setup a new user named "user"
RUN useradd user

#switch to the "user" user
USER user

##set home to the user's home directory

ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH

##set working directory to the user's home directory
WORKDIR $HOME/appl

##Copy the ccurrent directory contents into the container at $ home/app settinf the owner to
COPY --chown=user . $HOME/app

#start the FASTAPI App on Port 1234
CMD [ "uvicorn", "app:app", "--host","0.0.0.0" ,"--port", "1234"]
