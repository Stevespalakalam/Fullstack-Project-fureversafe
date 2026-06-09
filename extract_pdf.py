
import sys
import os

try:
    import pypdf
except ImportError:
    try:
        import PyPDF2 as pypdf
    except ImportError:
        print("Error: neither pypdf nor PyPDF2 is installed.")
        sys.exit(1)

pdf_path = r"C:\Users\steve\OneDrive\Desktop\Client assets\furever safe\Furever Safe Services Brochure.pdf.pdf"

try:
    reader = pypdf.PdfReader(pdf_path)
    text = ""
    for page in reader.pages:
        text += page.extract_text() + "\n"
    print(text)
except Exception as e:
    print(f"Error reading PDF: {e}")
