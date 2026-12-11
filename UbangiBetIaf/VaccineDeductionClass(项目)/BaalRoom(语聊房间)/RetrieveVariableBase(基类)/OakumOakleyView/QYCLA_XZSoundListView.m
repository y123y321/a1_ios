
#import "QYCLA_XZSoundListView.h"
#import "QYCLA_XZSayHiView.h"
#import "QYCLA_VoiceRoomMusicTool.h"

@implementation XZSoundModel



@end

@interface QYCLA_XZSoundListView ()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (strong, nonatomic) UICollectionView *collectionView;

@property (assign, nonatomic) NSInteger index;

@property (assign, nonatomic) BOOL isPlaying;

@end

@implementation QYCLA_XZSoundListView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.showsVerticalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.delegate = self;
        collectionView.dataSource = self;
        [collectionView registerClass:[XZSayCell class] forCellWithReuseIdentifier:kHMD("XZSayCell")];


        [self addSubview:collectionView];
        self.collectionView = collectionView;
        
        [collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
        
        MJWeakSelf;
        [[QYCLA_VoiceRoomMusicTool shareInstance] setQyParm_SoundEffectPlayComplete:^{
            weakSelf.titles[weakSelf.index].qyParm_isSeleted = false;
            if (weakSelf.index >= 0) {
                [weakSelf.collectionView reloadItemsAtIndexPaths:@[[NSIndexPath indexPathForItem:weakSelf.index inSection:0]]];
            }
            weakSelf.isPlaying = false;
        }];
        
    }
    return self;
}

- (void)setTitles:(NSArray<XZSoundModel *> *)titles {
    _titles = titles;
    [self.collectionView reloadData];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.titles.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    XZSayCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("XZSayCell") forIndexPath:indexPath];

    cell.qyParm_hiLabel.backgroundColor = kBackgroundColor;
    cell.qyParm_hiLabel.text = self.titles[indexPath.row].sound_effect_name;
    cell.qyParm_imgView.hidden = !self.titles[indexPath.row].qyParm_isSeleted;
    return cell;
    
}

- (CGSize)collectionView:( UICollectionView *)collectionView layout:( UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:( NSIndexPath *)indexPath {
    NSString *content = self.titles[indexPath.row].sound_effect_name;
    return CGSizeMake([content qyFunc_sizeWithFont:kGlobelMediumFont(12) maxH:kScaleWidth(30)].width + kScaleWidth(30), kScaleWidth(30));
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (_isPlaying) return;
    _isPlaying = true;
    NSString *url = self.titles[indexPath.row].sound_effect_source;
    self.titles[indexPath.row].qyParm_isSeleted = true;
    _index = indexPath.row;
    [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_soundPlayer loadResource:url callback:^(int errorCode) {
        [[QYCLA_VoiceRoomMusicTool shareInstance].qyParm_soundPlayer start];
    }];
    [self.collectionView reloadItemsAtIndexPaths:@[indexPath]];
    
    
}

@end
