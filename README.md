# OAuth2 Authentication with Keycloak and Docker Compose

![Review](https://img.shields.io/badge/Project%20Review-1.1-yellow) ![FTOptix](https://img.shields.io/badge/FTOptix%20Version-1.7.4.32-blue) ![Tested](https://img.shields.io/badge/Tested-Yes-brightgreen)

This project serves as an example to demonstrate OAuth2 authentication capabilities. It includes a Docker Compose setup that leverages Keycloak with a configured realm and client for OAuth2 with PKCE (Proof Key for Code Exchange).

This project aims to showcase the integration of advanced authentication mechanisms within industrial automation environments.

## Setup Instructions

> [!NOTE]
> An active internet connection is required for Docker to download the Keycloak image

1. **Install CA Certificate**:
   - Navigate to the `ProjectFiles/docker/certs` directory.
   - Locate the CA certificate file (`root_ca.crt`).
   - Install the CA certificate on your operating system:
     - **Windows**:
       - Open the certificate file.
       - Click "Install Certificate" and follow the prompts.
       
            > **Place the certificate in the Trusted Root Certification Authorities folder.**
            - Alternatively, from PowerShell as Administrator:

                ```powershell
                Import-Certificate -FilePath .\root_ca.crt `
                -CertStoreLocation Cert:\LocalMachine\Root
                ```

     - **Ubuntu**:
       - Copy the certificate file to `/usr/local/share/ca-certificates/`:

         ```sh
         sudo cp root_ca.crt /usr/local/share/ca-certificates/
         ```

       - Update the CA certificates:

         ```sh
         sudo update-ca-certificates
         ```

2. **Run Docker Compose**:

> [!NOTE]
> You can copy the entire folder to an external machine (or VM) that runs a Docker engine.

   - Open a terminal and navigate to the `ProjectFiles/docker` directory.
   - Execute the following command to start the Docker containers:

     ```sh
     docker-compose up
     ```

4. **Set the hosts file on Windows**:
   - Open **Notepad as administrator**, then open the file:

     ```text
     C:\Windows\System32\drivers\etc\hosts
     ```

   - Add the following line at the end:

     ```text
     127.0.0.1   keycloak.ftoptixdemo.oauth2
     ```

> [!IMPORTANT]
> If Docker is running on another machine, use the IP address of that machine instead.

5. **Start the FactoryTalk Optix Project**:
   - Open FactoryTalk Optix.
   - Open the project.
   - Start the project in emulation mode to test the OAuth2 authentication.
