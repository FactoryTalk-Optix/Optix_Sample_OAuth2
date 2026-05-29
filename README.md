# OAuth2 Authentication with Keycloak and Docker Compose

![Review](https://img.shields.io/badge/Project%20Review-1.0-yellow) ![FTOptix](https://img.shields.io/badge/FTOptix%20Version-1.7.3.39-blue) ![Tested](https://img.shields.io/badge/Tested-Yes-brightgreen)

This project serves as an example to demonstrate OAuth2 authentication capabilities. It includes a Docker Compose setup that leverages Keycloak with a configured realm and client for OAuth2 with PKCE (Proof Key for Code Exchange).

This project aims to showcase the integration of advanced authentication mechanisms within industrial automation environments.

## Setup Instructions

> [!NOTE]
> An active internet connection is required for Docker to download the Keycloak image

1. **Install CA Certificate**:
    - Navigate to the `ProjectFiles/docker/opensslgen` directory.
    - Locate the CA certificate file (`ca.crt`).
    - Install the CA certificate on your operating system:
        - **Windows**:
            - Open the certificate file.
            - Click "Install Certificate" and follow the prompts.
        - **Ubuntu**:
            - Copy the certificate file to `/usr/local/share/ca-certificates/`:

                ```sh
                sudo cp ca.crt /usr/local/share/ca-certificates/
                ```

            - Update the CA certificates:

                ```sh
                sudo update-ca-certificates
                ```

2. **Run Docker Compose**:
   - Open a terminal and navigate to the `ProjectFiles/docker` directory.
   - Execute the following command to start the Docker containers:

     ```sh
     docker-compose up
     ```

3. **Start FactoryTalk Optix Project**:
   - Open FactoryTalk Optix.
   - Open the project.
   - Start the project in emulation mode to test the OAuth2 authentication.  

> [!IMPORTANT]
> The docker and the optix project must run on the same machine since the certificate for the WebServer was issued for the 127.0.0.1 Web site
