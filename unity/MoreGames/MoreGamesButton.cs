// Put this on a uGUI Button: a click opens the More Games page. Nothing else to set up.
// Without the uGUI package it is left out, and MoreGames.Open() still works.
// Button pictures (light and dark, 64 to 256 px, and a wide one with "More games") are in Buttons/.
#if MORE_GAMES_UGUI
using UnityEngine;
using UnityEngine.UI;

namespace Ateo.MoreGames
{
    [RequireComponent(typeof(Button))]
    public class MoreGamesButton : MonoBehaviour
    {
        void Awake()
        {
            GetComponent<Button>().onClick.AddListener(MoreGames.Open);
        }
    }
}
#endif
