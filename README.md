<div align="center">
<img src="exports/wave-128x128.png" style="border-radius: 100%;" alt="JJ's persona waving" width="128" height="128" />

# JJ's Persona

I use this repository to manage my persona emotes, like the one above!
Here you'll find tools for exporting each emote into different formats & sizes, and for training LoRAs for different open-weight Stable Diffusion models.
</div>

---

## Repository Structure

```
Jack-Gledhill/persona
├── .github/          # Automated workflows running in this repository, and the tools they use
├── ansible/          # Ansible Playbooks for training LoRAs for different models
├── exports/          # Stores exports of the source files in various image formats and resolutions
├── loras/            # Pre-trained LoRA models
└── source/           # Full-resolution source files with captions for training LoRAs
```

---

## License

The source files, exports and LoRA models are licensed under the [CC BY-NC-ND 4.0 International 
License](https://creativecommons.org/licenses/by-nc-nd/4.0/) and should not be reproduced without proper attribution or for commercial purposes.

All other material in this repository is released under the [GNU General Public License v3.0](https://choosealicense.com/licenses/gpl-3.0/) unless otherwise specified. For full terms of the license, please see [LICENSE](LICENSE).