#!/usr/bin/env python3
"""
Post-generation hook for cookiecutter template.
This script runs after the project is generated.
"""
import shutil
import os

def main():
    """Copy sample environment file to .env and .env.template"""
    
    # Copy sample_env.txt to .env
    if os.path.exists('wiki/sample_env.txt'):
        shutil.copy2('wiki/sample_env.txt', '.env')
        print("✅ Created .env file from wiki/sample_env.txt")
        print("🔧 Please edit .env file with your actual values")
        print("⚠️  Remember: .env file should not be committed to git!")
    
    # Also copy to .env.template for reference
    if os.path.exists('wiki/sample_env.txt'):
        shutil.copy2('wiki/sample_env.txt', '.env.template')
        print("📝 Created .env.template for reference")
    
    print("\n🚀 Project setup complete!")
    print("📋 Next steps:")
    print("   1. type `cd {{ cookiecutter.project_slug }}` to navigate into your project directory.")
    print("   2. then run `poetry install --with dev` to install your virtual environment and dependencies")
    print("   3. open vs code by typing `code .` in the terminal")
    print("   4. Update .env file with your actual values")
    print("   5. Use VS Code tasks to build and run Docker containers")

if __name__ == '__main__':
    main()
