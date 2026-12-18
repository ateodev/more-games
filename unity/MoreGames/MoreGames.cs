// More Games: opens the page with the other games of the portfolio.
// Call MoreGames.Open() from any button, or put MoreGamesButton on a uGUI Button.
// The game key and the page address are in MoreGamesConfig.cs, written by the installer.
using UnityEngine;

namespace Ateo.MoreGames
{
    public static class MoreGames
    {
#if UNITY_IOS
        const string Platform = "ios";
#else
        const string Platform = "android";
#endif

        public static string Url => MoreGamesConfig.PageUrl + "?g=" + MoreGamesConfig.GameKey + "&p=" + Platform;

        public static void Open()
        {
            Application.OpenURL(Url);
        }
    }
}
