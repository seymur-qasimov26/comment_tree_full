# Comment Tree Full

Media ekleri, reaksiyonlar, yanıtlar ve gerçek zamanlı güncellemeler desteği ile iç içe yorum ağaçları görüntülemek için son derece özelleştirilebilir bir Flutter paketi.

[![pub package](https://img.shields.io/pub/v/comment_tree_full.svg)](https://pub.dev/packages/comment_tree_full)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Özellikler

✨ **İç İçe Yorum Ağaçları** - Güzel ağaç çizgileriyle sınırsız seviyede iç içe yanıtlar görüntüleme  
📸 **Media Desteği** - Yorumlara resim, video ve ses ekleme  
👍 **Reaksiyonlar** - Yerleşik beğeni/beğenmeme işlevselliği  
✏️ **Düzenle & Sil** - Kullanıcıların kendi yorumlarını düzenlemesine ve silmesine izin verme  
🎨 **Tamamen Özelleştirilebilir** - Renkleri, stilleri ve davranışları özelleştirme  
📱 **Responsive** - Tüm ekran boyutlarında sorunsuz çalışma  
🌙 **Karanlık Mod** - Yerleşik karanlık tema desteği  
⚡ **Performans** - Büyük yorum ağaçları için optimize edilmiş  
🔄 **Daha Fazla Yükle** - Daha fazla yanıt yüklemek için sayfalama desteği  
🎯 **Tip Güvenli** - Güçlü tipleme ile saf Dart ile yazılmış  

## Kurulum

Paketinizin `pubspec.yaml` dosyasına bunu ekleyin:

```yaml
dependencies:
  comment_tree_full: ^0.1.0
```

Sonra çalıştırın:

```bash
flutter pub get
```

## Hızlı Başlangıç

### Temel Kullanım

```dart
import 'package:comment_tree_full/comment_tree_full.dart';

// Yorumlarınızı oluşturun
final comments = [
  CommentData(
    id: '1',
    userName: 'Ahmet Yılmaz',
    userImage: 'https://example.com/avatar.jpg',
    time: '2 saat önce',
    content: 'Bu harika bir gönderi!',
    likes: 10,
    dislikes: 2,
    replies: [
      CommentData(
        id: '2',
        userName: 'Ayşe Demir',
        time: '1 saat önce',
        content: 'Katılıyorum!',
        likes: 5,
        dislikes: 0,
      ),
    ],
  ),
];

// Yorum ağacını görüntüleyin
CommentTreeWidget(
  comments: comments,
  config: CommentTreeConfig(
    onUpvote: (commentId) async {
      // Beğeni işlemini yönetin
    },
    onDownvote: (commentId) async {
      // Beğenmeme işlemini yönetin
    },
    onReply: (commentId, userName) {
      // Yanıt işlemini yönetin
    },
  ),
)
```

### Yorum Girişi ile

```dart
Column(
  children: [
    Expanded(
      child: CommentTreeWidget(
        comments: comments,
        config: config,
        currentUserId: 'user123',
      ),
    ),
    CommentInputWidget(
      config: config,
      onPickMedia: () async {
        // Media öğelerinin listesini döndürün
        return [];
      },
      onRecordAudio: () async {
        // Ses dosyası yolunu döndürün
        return null;
      },
    ),
  ],
)
```

## Gelişmiş Kullanım

### Özel Tema

```dart
CommentTreeWidget(
  comments: comments,
  config: config,
  theme: CommentTreeTheme(
    commentBackgroundColor: Colors.blue[50]!,
    userNameColor: Colors.blue,
    treeLineColor: Colors.blue[200]!,
    commentTextStyle: TextStyle(fontSize: 14),
  ),
)
```

### Karanlık Mod

```dart
CommentTreeWidget(
  comments: comments,
  config: config,
  theme: CommentTreeTheme.dark(),
)
```

### Media Ekleri

```dart
CommentData(
  id: '1',
  userName: 'Ahmet Yılmaz',
  time: '2 saat önce',
  content: 'Bu resme bakın!',
  mediaItems: [
    CommentMediaItem(
      type: 'image',
      url: 'https://example.com/image.jpg',
    ),
    CommentMediaItem(
      type: 'video',
      url: 'https://example.com/video.mp4',
      thumbnailUrl: 'https://example.com/thumb.jpg',
      video720pUrl: 'https://example.com/video_720p.mp4',
    ),
    CommentMediaItem(
      type: 'audio',
      url: 'https://example.com/audio.mp3',
      durationSeconds: 120,
    ),
  ],
)
```

### Daha Fazla Yanıt Yükle

```dart
CommentTreeConfig(
  onLoadMoreReplies: (parentId) async {
    // Ana yorum için daha fazla yanıt yükleyin
    final moreReplies = await fetchMoreReplies(parentId);
    // Durumunuzu güncelleyin
  },
)
```

### Özel Avatar Oluşturucu

```dart
CommentTreeConfig(
  avatarBuilder: (imageUrl, userName) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.blue, Colors.purple],
        ),
      ),
      child: Center(
        child: Text(
          userName[0].toUpperCase(),
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  },
)
```

### Sayfalama

```dart
CommentTreeWidget(
  comments: comments,
  config: config,
  onScrollToBottom: () {
    // Daha fazla yorum yükleyin
    loadMoreComments();
  },
)
```

## Yapılandırma Seçenekleri

### CommentTreeConfig

| Özellik | Tip | Varsayılan | Açıklama |
|---------|-----|-----------|----------|
| `maxLinesBeforeExpand` | `int` | `3` | "Devamını oku" gösterilmeden önceki maksimum satır sayısı |
| `readMoreText` | `String` | `'Read more'` | Genişletme bağlantısı metni |
| `readLessText` | `String` | `'Read less'` | Daraltma bağlantısı metni |
| `viewMoreRepliesText` | `String` | `'View more replies'` | Daha fazla görüntüle düğmesi metni |
| `replyButtonText` | `String` | `'Reply'` | Yanıtla düğmesi metni |
| `showReactions` | `bool` | `true` | Beğeni/beğenmeme düğmelerini göster |
| `showMedia` | `bool` | `true` | Media eklerini göster |
| `showReplyButton` | `bool` | `true` | Yanıtla düğmesini göster |
| `showEditDeleteOptions` | `bool` | `true` | Kendi yorumlar için düzenle/sil göster |
| `enableAudioRecording` | `bool` | `true` | Ses kaydını etkinleştir |
| `enableVideoRecording` | `bool` | `true` | Video kaydını etkinleştir |
| `enableImagePicker` | `bool` | `true` | Resim seçiciyi etkinleştir |
| `maxMediaItems` | `int` | `10` | Yorum başına maksimum media öğesi |
| `avatarSize` | `double` | `36.0` | Kullanıcı avatarlarının boyutu |
| `levelSpacing` | `double` | `40.0` | İç içe yanıtlar için girinti |
| `commentBorderRadius` | `double` | `14.0` | Yorum balonları için köşe yarıçapı |

### Callback'ler

| Callback | Parametreler | Açıklama |
|----------|-------------|----------|
| `onUpvote` | `String commentId` | Beğeni tıklandığında çağrılır |
| `onDownvote` | `String commentId` | Beğenmeme tıklandığında çağrılır |
| `onReply` | `String commentId, String userName` | Yanıtla tıklandığında çağrılır |
| `onEdit` | `String commentId, String content, List<CommentMediaItem>? media` | Düzenle tıklandığında çağrılır |
| `onDelete` | `String commentId` | Sil tıklandığında çağrılır |
| `onLoadMoreReplies` | `String parentId` | "Daha fazla yükle" tıklandığında çağrılır |
| `onSubmitComment` | `String content, List<CommentMediaItem>? media, String? replyToId` | Yorum gönderildiğinde çağrılır |

## Modeller

### CommentData

```dart
CommentData(
  id: 'benzersiz_id',            // Gerekli: Benzersiz tanımlayıcı
  userName: 'Ahmet Yılmaz',      // Gerekli: Yazar adı
  userImage: 'url_veya_yol',     // Opsiyonel: Avatar URL'si
  time: '2 saat önce',           // Gerekli: Zaman damgası
  content: 'Yorum metni',        // Gerekli: Yorum içeriği
  likes: 10,                     // Opsiyonel: Beğeni sayısı
  dislikes: 2,                   // Opsiyonel: Beğenmeme sayısı
  authorUserId: 'user123',       // Opsiyonel: İzin kontrolleri için
  replyTo: 'Ayşe',               // Opsiyonel: Yanıt hedef adı
  mediaItems: [],                // Opsiyonel: Media ekleri
  replies: [],                   // Opsiyonel: İç içe yanıtlar
  isAnonymous: false,            // Opsiyonel: Anonim bayrağı
  customData: {},                // Opsiyonel: Özel veri
)
```

### CommentMediaItem

```dart
CommentMediaItem(
  type: 'image',                 // Gerekli: 'image', 'video' veya 'audio'
  url: 'https://...',            // Gerekli: Media URL'si veya dosya yolu
  thumbnailUrl: 'https://...',   // Opsiyonel: Video küçük resmi
  video480pUrl: 'https://...',   // Opsiyonel: 480p kalite
  video720pUrl: 'https://...',   // Opsiyonel: 720p kalite
  durationSeconds: 120,          // Opsiyonel: Ses/video süresi
)
```

## Örnekler

Tam çalışan bir örnek için [example](example/) dizinine bakın.

## Katkıda Bulunma

Katkılar memnuniyetle karşılanır! Lütfen bir Pull Request göndermekten çekinmeyin.

1. Repository'yi fork edin
2. Feature branch'inizi oluşturun (`git checkout -b feature/HarikaOzellik`)
3. Değişikliklerinizi commit edin (`git commit -m 'Harika bir özellik ekle'`)
4. Branch'e push edin (`git push origin feature/HarikaOzellik`)
5. Bir Pull Request açın

## Lisans

Bu proje MIT Lisansı altında lisanslanmıştır - detaylar için [LICENSE](LICENSE) dosyasına bakın.

## Destek

Bu paketi yararlı buluyorsanız, lütfen [GitHub](https://github.com/seymur-qasimov26/comment_tree_full)'da bir ⭐ verin!

Sorunlar ve özellik istekleri için lütfen [issue tracker](https://github.com/seymur-qasimov26/comment_tree_full/issues)'a bildirin.

## Değişiklik Günlüğü

Değişikliklerin listesi için [CHANGELOG.md](CHANGELOG.md)'ye bakın.

## Yazar

❤️ ile oluşturuldu
