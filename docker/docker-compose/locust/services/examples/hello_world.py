# services/examples/hello_world.py

from locust import HttpUser, task

class HelloWorldUser(HttpUser):

    @task
    def hello(self):
        self.client.get("/")
