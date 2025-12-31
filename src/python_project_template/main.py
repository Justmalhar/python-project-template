import os
import logging
from dotenv import load_dotenv

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

def main():
    # Load environment variables from .env file
    load_dotenv()
    
    logger.info("Starting up the application...")
    
    env_var = os.getenv("EXAMPLE_VAR", "Default Value")
    logger.info(f"Loaded EXAMPLE_VAR: {env_var}")
    
    print("Hello from python-project-template!")

if __name__ == "__main__":
    main()
