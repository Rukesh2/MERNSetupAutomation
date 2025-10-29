#!/bin/bash

echo "starting project setup..."
echo "searching for necessary files before creating the folder setup..."

if ! command -v node > /dev/null 2>&1; then
  echo "Node isn't installed please install and run the script again !!"
  exit 1
fi

if ! command -v npm > /dev/null 2>&1; then
  echo "npm isn't installed please install npm and run the script again!!"
  exit 1
fi

echo "================================================================"
echo "completed checking for dependencies initializing the project setup.."
echo "================================================================"

read -p "enter your project name: " project

if [ -z "$project" ]; then
  echo "Project name cannot be empty!"
  exit 1
fi

if [ -d "$project" ]; then
  echo "Project '$project' already exists. Deleting old setup..."
  rm -rf "$project"
fi

mkdir "$project"
cd "$project" || exit
echo "started initializing the setup for frontend"

npm create vite@latest client -- --template react --skip-git --yes

cd client || exit
mkdir -p src/{pages,components,lib,context}
npm install react-router-dom axios

echo "setting up tailwind.."
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p

cat > tailwind.config.js << 'EOF'
/** @type {import('tailwindcss').Config} */
export default {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
EOF

cat > src/index.css << 'EOF'
@tailwind base;
@tailwind components;
@tailwind utilities;
EOF

echo "completed setting up frontend and tailwind setup for the project.."
cd ..

echo "started initializing the setup for the backend..."
mkdir backend
cd backend 

echo "creating the folders.."
mkdir -p models routes middleware config

echo "creating package.json and installing dependencies.."
cat > package.json << 'EOF'
{
  "name": "backend",
  "version": "1.0.0",
  "main": "server.js",
  "type": "module",
  "scripts": {
    "start": "nodemon server.js"
  },
  "dependencies": {},
  "devDependencies": {}
}
EOF

npm i dotenv cors axios express
npm i nodemon --save-dev

cat > server.js << 'EOF'
import express from 'express'
import cors from 'cors'
import 'dotenv/config'

const app = express()
const PORT = process.env.PORT || 4000

app.use(express.json())
app.use(cors())

app.get('/', (req, res) => {
  res.send("server is live!!")
})

app.listen(PORT, () => {
  console.log(`server is running live at http://localhost:${PORT}`)
})
EOF

echo "completed setting up the backend setup"

echo "=========="
echo "COMPLETED SETUP"
echo "Frontend: ./client"
echo "Backend:  ./backend"
echo "Run the servers using:"
echo "cd client && npm run dev"
echo "cd backend && npm start"
echo "=========="
