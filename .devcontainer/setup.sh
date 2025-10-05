#!/bin/bash
set -e

echo "Setting up PlantUML development environment..."

# Update package list
sudo apt-get update

## Install Graphviz (required for PlantUML)
echo "Installing Graphviz..."
sudo apt-get install -y graphviz

# Install PlantUML
echo "Installing PlantUML..."
PLANTUML_VERSION="1.2025.7"
PLANTUML_JAR="/usr/local/bin/plantuml.jar"
sudo wget -O "$PLANTUML_JAR" "https://github.com/plantuml/plantuml/releases/download/v${PLANTUML_VERSION}/plantuml-${PLANTUML_VERSION}.jar"

# Create plantuml wrapper script
echo "Creating PlantUML command wrapper..."
sudo tee /usr/local/bin/plantuml > /dev/null << 'EOF'
#!/bin/bash
java -jar /usr/local/bin/plantuml.jar "$@"
EOF

sudo chmod +x /usr/local/bin/plantuml

# Install Japanese fonts
echo "Installing Japanese fonts..."
sudo apt-get install -y fonts-ipafont fonts-ipaexfont fonts-noto-cjk

# Verify installation
echo "Verifying installation..."
java -version
plantuml -version
dot -V

# PlantUML serverが既に起動していない場合のみ起動
echo "Starting PlantUML server..."
if ! docker ps | grep -q plantuml-server; then
    docker run -d \
        --name plantuml-server \
        -p 8080:8080 \
        plantuml/plantuml-server:jetty
    echo "PlantUML server started on port 8080"
else
    echo "PlantUML server is already running"
fi