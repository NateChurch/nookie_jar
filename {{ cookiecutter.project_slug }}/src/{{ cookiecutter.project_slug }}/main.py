# This file is the file run in the docker container. Here is some example code to get you started.

from logging import getLogger

logger = getLogger(__name__)

def sample():


    from {{ cookiecutter.project_slug }} import hello_world

    logger.debug("Starting Hello World application")
    logger.info(f"{hello_world()}")
    logger.debug("Hello World application finished")

# This will run when this file is executed directly of when run as a module.
if __name__ == "__main__":
    sample()
