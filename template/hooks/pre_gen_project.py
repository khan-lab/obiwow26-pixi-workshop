"""Check the answers before any file is created."""

import re
import sys

slug = "{{ cookiecutter.project_slug }}"

if not re.fullmatch(r"[a-z][a-z0-9-]*[a-z0-9]", slug):
    sys.exit(f"ERROR: '{slug}' is not a good folder name. Use lowercase letters, digits and dashes, e.g. ltee-project.")
