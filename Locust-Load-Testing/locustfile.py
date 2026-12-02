from locust import HttpUser, task, between


class WebsiteUser(HttpUser):
    wait_time = between(1, 3)

    @task
    def view_posts(self):
        self.client.get("/posts")

    @task
    def view_users(self):
        self.client.get("/users")
