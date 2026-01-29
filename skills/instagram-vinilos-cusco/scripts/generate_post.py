#!/usr/bin/env python3
"""
Script to generate Instagram posts for vinyl records.
This script searches for album information and creates engaging posts.
"""

import json
import sys

def generate_instagram_post(album_info):
    """
    Generate an Instagram post for a vinyl record.
    
    Args:
        album_info: Dict with keys: artist, album, year, description, tracks, genre
    
    Returns:
        Formatted Instagram post text
    """
    artist = album_info.get('artist', '')
    album = album_info.get('album', '')
    year = album_info.get('year', '')
    description = album_info.get('description', '')
    tracks = album_info.get('tracks', [])
    genre = album_info.get('genre', '')
    
    # Build the post
    post = f"{description}\n\n"
    
    # Add tracks if available
    if tracks:
        tracks_str = ', '.join([f'"{track}"' for track in tracks[:3]])
        post += f"Includes hits como {tracks_str}. "
    
    post += "Una producción épica que sigue siendo relevante. Imprescindible en cualquier colección.\n"
    post += "➡️ Reserva tu copia ahora. Contacta por DM para consultar stock.\n"
    
    # Generate hashtags
    hashtags = []
    if artist:
        # Remove spaces and special chars for hashtag
        artist_tag = artist.replace(' ', '').replace('.', '')
        hashtags.append(f"#{artist_tag}")
    if album:
        album_tag = album.replace(' ', '').replace('.', '')
        hashtags.append(f"#{album_tag}")
    if genre:
        hashtags.append(f"#{genre.replace(' ', '')}")
    
    # Add generic hashtags
    hashtags.extend([
        "#VinylCollector",
        "#VinylCommunity", 
        "#Vinilo",
        "#MusicaEnVinilo",
        "#ColeccionDeVinilos"
    ])
    
    post += " ".join(hashtags)
    
    return post

if __name__ == "__main__":
    # Example usage
    if len(sys.argv) > 1:
        album_data = json.loads(sys.argv[1])
        print(generate_instagram_post(album_data))
    else:
        example = {
            "artist": "La Ley",
            "album": "Invisible",
            "year": "1995",
            "description": "La obra maestra del rock latino de los 90s en vinilo. 🎸 \"Invisible\" (1995) es considerado el mejor disco de La Ley, grabado tras la muerte de su fundador Andrés Bobe. Este álbum es un acto de magia y conexión espiritual que marcó un antes y un después en el rock latino.",
            "tracks": ["El Duelo", "Día Cero", "Cielo Market"],
            "genre": "RockLatino"
        }
        print(generate_instagram_post(example))
