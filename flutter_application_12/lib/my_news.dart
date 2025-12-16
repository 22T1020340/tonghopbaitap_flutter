import 'package:flutter/material.dart';
import 'model/news.dart';
import 'api.dart';

class MyNews extends StatefulWidget {
  const MyNews({super.key});

  @override
  State<MyNews> createState() => _MyNewsState();
}

class _MyNewsState extends State<MyNews> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin tức Tesla'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return FutureBuilder(
      future: testAPI.getAllNews(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasData) {
          return ListView.builder(
            itemCount: snap.data!.length,
            itemBuilder: (context, index) {
              return itemNews(snap.data![index]);
            },
          );
        }
        return const Center(child: Text('Không có dữ liệu'));
      },
    );
  }

  Widget itemNews(News news) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NewsDetail(news: news)),
        );
      },
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              hinhAnhList(news.urlToImage),
              const SizedBox(width: 12),
              noiDungList(news),
            ],
          ),
        ),
      ),
    );
  }

  Widget hinhAnhList(String? url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: url != null
          ? Image.network(
              url,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => placeholderImage(100, 100, 40, 10),
            )
          : placeholderImage(100, 100, 40, 10),
    );
  }

  Widget placeholderImage(double width, double height, double iconSize, double fontSize) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue[300]!, Colors.blue[600]!],
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.article, size: iconSize, color: Colors.white),
          const SizedBox(height: 4),
          Text(
            'News',
            style: TextStyle(
              fontSize: fontSize,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget noiDungList(News news) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            news.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          if (news.description != null) ...[
            Text(
              news.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 4),
          ],
          Text(
            news.formattedDate,
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }
}

class NewsDetail extends StatelessWidget {
  final News news;

  const NewsDetail({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết tin tức'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: myBody(context),
    );
  }

  Widget myBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          anhBia(),
          const SizedBox(height: 20),
          tieuDe(),
          const SizedBox(height: 10),
          if (news.author != null) tacGia(),
          const SizedBox(height: 15),
          thoiGian(),
          const SizedBox(height: 20),
          if (news.description != null) moTa(),
          if (news.content != null) noiDungChiTiet(),
          nutXemGoc(context),
        ],
      ),
    );
  }

  Widget anhBia() {
    return Center(
      child: news.urlToImage != null
          ? Image.network(
              news.urlToImage!,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => placeholderDetail(),
            )
          : placeholderDetail(),
    );
  }

  Widget placeholderDetail() {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue[400]!, Colors.blue[700]!],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.article, size: 80, color: Colors.white),
          SizedBox(height: 10),
          Text(
            'Tin tức Tesla',
            style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget tieuDe() {
    return Text(
      news.title,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }

  Widget tacGia() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        news.author!,
        style: TextStyle(
          fontSize: 12,
          color: Colors.blue[900],
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget thoiGian() {
    return Row(
      children: [
        const Icon(Icons.access_time, size: 16, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          news.formattedDate,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget moTa() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mô tả',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          news.description!,
          style: const TextStyle(fontSize: 16, height: 1.5, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget noiDungChiTiet() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Nội dung',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          news.content!,
          style: const TextStyle(fontSize: 15, height: 1.6),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  Widget nutXemGoc(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => hienDialogLink(context),
        icon: const Icon(Icons.open_in_browser),
        label: const Text(
          'Xem bài viết gốc',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          backgroundColor: Colors.green[700],
        ),
      ),
    );
  }

  void hienDialogLink(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Bài viết gốc'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Copy link sau để mở trong trình duyệt:'),
              const SizedBox(height: 10),
              SelectableText(
                news.url,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blue[700],
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Đóng'),
            ),
          ],
        );
      },
    );
  }
}