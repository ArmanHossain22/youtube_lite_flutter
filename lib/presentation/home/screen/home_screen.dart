import 'package:flutter/material.dart';
import 'package:youtube_lite_flutter/core/constants/app_colors.dart';
import 'package:youtube_lite_flutter/core/constants/app_strings.dart';
import 'package:youtube_lite_flutter/core/constants/youtube_urls.dart';
import 'package:youtube_lite_flutter/presentation/home/screen/widgets/youtube_nav_tile.dart';
import 'package:youtube_lite_flutter/presentation/youtube/screen/youtube_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _openUrl(String title, String url)
  {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => YoutubeScreen(url: url, title: title))
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(child: _buildNavList())
        ]
      ),
    );
  }

  PreferredSizeWidget _buildAppBar()
  {
    return AppBar(
      title: Row(
        children: [
          Container(
            height: 26,
            width: 36,
            decoration: BoxDecoration(
              color: AppColors.youtubePrimary,
              borderRadius: BorderRadius.circular(6)
            ),
            child: Icon(Icons.play_arrow_rounded),
          ),
          SizedBox(width: 8),
          Text(
            AppStrings.appName,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          )
        ],
      ),
      actions: [
        IconButton(onPressed: (){}, icon: Icon(Icons.search_rounded)),
        IconButton(onPressed: (){}, icon: Icon(Icons.notifications)),
      ],
    );
  }

  Widget _buildNavList() {
    return ListView(
      children: [
        _buildSectionHeader(AppStrings.sectionBrowse),
        YoutubeNavTile(icon: Icons.home_rounded, label: AppStrings.navHome, onTap: ()=> _openUrl(AppStrings.navHome, YoutubeUrls.home)),
        YoutubeNavTile(icon: Icons.slideshow_rounded, label: AppStrings.navShorts, onTap: ()=> _openUrl(AppStrings.navShorts, YoutubeUrls.shorts)),
        YoutubeNavTile(icon: Icons.subscriptions_rounded, label: AppStrings.navSubscriptions, onTap: ()=> _openUrl(AppStrings.navSubscriptions, YoutubeUrls.subscriptions)),
        YoutubeNavTile(icon: Icons.explore_rounded, label: AppStrings.navTrending, onTap: ()=> _openUrl(AppStrings.navTrending, YoutubeUrls.trending)),
        Divider(color: AppColors.divider, height: 1, indent: 16, endIndent: 16),
        _buildSectionHeader(AppStrings.sectionLibrary),
        YoutubeNavTile(icon: Icons.history_rounded, label: AppStrings.navHistory, onTap: ()=> _openUrl(AppStrings.navHistory, YoutubeUrls.history)),
        YoutubeNavTile(icon: Icons.watch_later_rounded, label: AppStrings.navWatchLater, onTap: ()=> _openUrl(AppStrings.navWatchLater, YoutubeUrls.watchLater)),
        YoutubeNavTile(icon: Icons.thumb_up_outlined, label: AppStrings.navLikedVideos, onTap: ()=> _openUrl(AppStrings.navLikedVideos, YoutubeUrls.likedVideos)),
        Divider(color: AppColors.divider, height: 1, indent: 16, endIndent: 16),
        _buildSectionHeader(AppStrings.sectionMore),
        YoutubeNavTile(icon: Icons.settings_outlined, label: AppStrings.navSettings, onTap: ()=> _openUrl(AppStrings.navSettings, YoutubeUrls.settings)),
        YoutubeNavTile(icon: Icons.help_outline_rounded, label: AppStrings.navHelp, onTap: ()=> _openUrl(AppStrings.navHelp, YoutubeUrls.help)),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 12),
      child: Text(
        title,
        style: TextStyle(
          color: AppColors.textHint,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
