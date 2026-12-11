
#import "QYCLA_NBLFileListViewController.h"
#import "QYCLA_NBLFileListShowViewController.h"
#import "QYCLA_NBLFileInfo.h"
#import "QYCLA_NBLFileItemCell.h"
#import "QYCLA_NBLFileMenuTool.h"
#import "QYCLA_NBLFileGalleryView.h"
#import "QYCLA_NBLEditGalleryView.h"
#import "QYCLA_NBLSortOperationInfo.h"
#import "QYCLA_NBLFileSortTool.h"

static NSString *fileItemCellIdentifier = @"fileItemCellIdentifier";

@interface QYCLA_NBLFileListViewController ()<UITableViewDataSource, UITableViewDelegate, UIGestureRecognizerDelegate, UISearchBarDelegate, NBLFileMenuToolDelegate, NBLFileGalleryViewDelegate, NBLEditGalleryViewDelegate, UIActionSheetDelegate, NBLFileListShowViewControllerDelegate>


@property (nonatomic, strong) UIView *qyParm_searchBGView;
@property (nonatomic, strong) UIBarButtonItem *qyParm_backButtonItem;
@property (nonatomic, strong) UIBarButtonItem *qyParm_moreButtonItem;
@property (nonatomic, strong) UIBarButtonItem *qyParm_doneButtonItem;
@property (nonatomic, strong) UILabel *qyParm_currentLocationLabel;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIAlertView *qyParm_deleteAlertView;
@property (nonatomic, strong) UIAlertView *qyParm_renameAlertView;
@property (nonatomic, strong) QYCLA_NBLFileGalleryView *qyParm_galleryView;
@property (nonatomic, strong) QYCLA_NBLEditGalleryView *qyParm_editGalleryView;
@property (nonatomic, strong) UISearchBar *searchBar;
@property (nonatomic, strong) NSArray *filesArr;
@property (nonatomic, strong) NSArray *qyParm_sortInfos;
@property (nonatomic, strong) QYCLA_NBLSortOperationInfo *qyParm_sortOperationInfo;
@property (nonatomic, strong) UIDocumentInteractionController *qyParm_documentInteractionController;
@property (nonatomic, strong) UIActionSheet *qyParm_actionSheet;
@property (nonatomic, strong) NSIndexPath *selectedIndexPath;

@property (nonatomic, assign) BOOL qyParm_previousNavBarHidden;
@property (nonatomic, assign) BOOL qyParm_previousNavBarTranslucent;
@property (nonatomic, assign) BOOL qyParm_didSavePreviousStateOfNavBar;
@property (nonatomic, assign) UIBarStyle qyParm_previousNavBarStyle;
@property (nonatomic, assign) UIStatusBarStyle qyParm_previousStatusBarStyle;
@property (nonatomic, strong) UIColor *previousNavBarTintColor;
@property (nonatomic, strong) UIColor *previousNavBarBarTintColor;
@property (nonatomic, strong) UIBarButtonItem *qyParm_previousViewControllerBackButton;
@property (nonatomic, strong) UIImage *qyParm_previousNavigationBarBackgroundImageDefault;

@end

@implementation QYCLA_NBLFileListViewController


- (void)dealloc
{
    _tableView.delegate = nil;
    _tableView.dataSource = nil;
}


- (void)viewDidLoad
{
    [super viewDidLoad];
    [self initUI];
    [self refreshCurrentLocation];
}


- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self storePreviousNavBarAppearance];
    [self setNavBarAppearance:animated];
}


- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    [self restorePreviousNavBarAppearance:animated];
}


- (UIView *)qyParm_searchBGView
{
    if (!_qyParm_searchBGView) {
        UIView *qyParm_searchBGView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 40)];
        qyParm_searchBGView.backgroundColor = [UIColor colorWithRed:0.94 green:0.94 blue:0.96 alpha:1.0];
        qyParm_searchBGView.autoresizingMask = UIViewAutoresizingFlexibleWidth;
        _qyParm_searchBGView = qyParm_searchBGView;
    }
    
    return _qyParm_searchBGView;
}


- (UIBarButtonItem *)qyParm_moreButtonItem
{
    if (!_qyParm_moreButtonItem) {
        UIBarButtonItem *qyParm_moreButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:kHMD("icon.bundle/more")] style:UIBarButtonItemStylePlain target:self action:@selector(moreAction)];

        _qyParm_moreButtonItem = qyParm_moreButtonItem;
    }
    
    return _qyParm_moreButtonItem;
}


- (UIBarButtonItem *)qyParm_doneButtonItem
{
    if (!_qyParm_doneButtonItem) {
        UIBarButtonItem *qyParm_doneButtonItem = [[UIBarButtonItem alloc] initWithTitle:kHMD("Done") style:UIBarButtonItemStyleDone target:self action:@selector(doneAction)];

        _qyParm_doneButtonItem = qyParm_doneButtonItem;
    }

    return _qyParm_doneButtonItem;
}

- (UIBarButtonItem *)qyParm_backButtonItem
{
    if (!_qyParm_backButtonItem) {
        UIBarButtonItem *qyParm_backButtonItem = [[UIBarButtonItem alloc] initWithImage:[UIImage imageNamed:kHMD("icon.bundle/close")] style:UIBarButtonItemStylePlain target:self action:@selector(backAction)];

        _qyParm_backButtonItem = qyParm_backButtonItem;
    }
    
    return _qyParm_backButtonItem;
}


- (UILabel *)qyParm_currentLocationLabel
{
    if (!_qyParm_currentLocationLabel) {
        UILabel *qyParm_currentLocationLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, 0, 200, 40)];
        qyParm_currentLocationLabel.textColor = [UIColor whiteColor];
        qyParm_currentLocationLabel.font = [UIFont systemFontOfSize:12.0f];
        qyParm_currentLocationLabel.lineBreakMode = NSLineBreakByTruncatingHead;
        _qyParm_currentLocationLabel = qyParm_currentLocationLabel;
    }
    
    return _qyParm_currentLocationLabel;
}


- (UITableView *)tableView
{
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectMake(0, 50, self.view.frame.size.width, self.view.frame.size.height - 50) style:UITableViewStylePlain];
        tableView.backgroundColor = [UIColor whiteColor];
        tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        tableView.dataSource = self;
        tableView.delegate = self;
        UIView *view = [[UIView alloc] init];
        view.backgroundColor = [UIColor clearColor];
        tableView.tableFooterView = view;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [tableView registerClass:[QYCLA_NBLFileItemCell class]
          forCellReuseIdentifier:fileItemCellIdentifier];
        _tableView = tableView;
    }
    
    return _tableView;
}


- (QYCLA_NBLFileGalleryView *)qyParm_galleryView
{
    if (!_qyParm_galleryView) {
        QYCLA_NBLFileGalleryView *qyParm_galleryView = [[QYCLA_NBLFileGalleryView alloc] initWithFrame:CGRectMake(0, 50, self.view.frame.size.width, self.view.frame.size.height - 50)];
        qyParm_galleryView.delegate = self;
        qyParm_galleryView.hidden = YES;
        _qyParm_galleryView = qyParm_galleryView;
    }
    
    return _qyParm_galleryView;
}


- (QYCLA_NBLEditGalleryView *)qyParm_editGalleryView
{
    if (!_qyParm_editGalleryView) {
        QYCLA_NBLEditGalleryView *qyParm_editGalleryView = [[QYCLA_NBLEditGalleryView alloc] initWithFrame:CGRectMake(0, self.view.frame.size.height, self.view.frame.size.width, 60)];
        qyParm_editGalleryView.delegate = self;
        _qyParm_editGalleryView = qyParm_editGalleryView;
    }
    
    return _qyParm_editGalleryView;
}


- (UISearchBar *)searchBar
{
    if (!_searchBar) {
        UISearchBar *searchBar = [[UISearchBar alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 40)];
        searchBar.delegate = self;
        searchBar.placeholder = kHMD("Global Search");

        _searchBar = searchBar;
    }
    
    return _searchBar;
}


- (NSArray *)filesArr
{
    if (!_filesArr) {
        NSArray *filesArr = [NSArray array];
        _filesArr = filesArr;
    }
    
    return _filesArr;
}


- (NSArray *)qyParm_sortInfos
{
    if (!_qyParm_sortInfos) {
        QYCLA_NBLSortOperationInfo *nameSortInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:kNBLSortCategoryFileName
                                                                                      qyParm_sortOrder:kNBLSortNoOrder];
         QYCLA_NBLSortOperationInfo *sizeSortInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:kNBLSortCategoryFileSize
                                                                                       qyParm_sortOrder:kNBLSortNoOrder];
         QYCLA_NBLSortOperationInfo *typeSortInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:kNBLSortCategoryFileType
                                                                                       qyParm_sortOrder:kNBLSortNoOrder];
         QYCLA_NBLSortOperationInfo *modifyDateSortInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:kNBLSortCategoryModifyDate
                                                                                             qyParm_sortOrder:kNBLSortNoOrder];
        QYCLA_NBLSortOperationInfo *noSortInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:kNBLSortCategoryNone qyParm_sortOrder:kNBLSortNoOrder];
        NSArray *qyParm_sortInfos = [NSArray arrayWithObjects:nameSortInfo, sizeSortInfo, typeSortInfo, modifyDateSortInfo, noSortInfo, nil];
        _qyParm_sortInfos = qyParm_sortInfos;
        _qyParm_sortOperationInfo = noSortInfo;
    }

    return _qyParm_sortInfos;
}


- (void)initUI
{
    self.edgesForExtendedLayout = UIRectEdgeNone;
    self.view.backgroundColor = [UIColor whiteColor];
    self.gk_navTitleView = self.qyParm_currentLocationLabel;
    self.gk_navRightBarButtonItem = self.qyParm_moreButtonItem;
    self.gk_navLeftBarButtonItem = self.qyParm_backButtonItem;
    [self.qyParm_searchBGView addSubview:self.searchBar];
    [self.view addSubview:self.qyParm_searchBGView];
    [self.view addSubview:self.tableView];
    [self.view addSubview:self.qyParm_galleryView];
}


- (void)refreshCurrentLocation
{
    [self updateCurrentLocation];
    [self listAllFiles];
}


- (void)reloadData
{
    [self.tableView reloadData];
    [self.qyParm_galleryView reloadDataWithDataSource:self.filesArr];
}

- (void)updateCurrentLocation
{
    self.qyParm_currentLocationLabel.text = self.qyParm_currentLocation;
}


- (void)updateBackButton:(UIImage *)qyParm_img
{
    if ([[self.qyParm_currentLocation stringByDeletingLastPathComponent] isEqualToString:NSHomeDirectory()]) {
        self.qyParm_backButtonItem.image = qyParm_img;
    }
}


- (void)listAllFiles
{
    self.filesArr = nil;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSError *error = nil;
    NSArray *files = [fileManager contentsOfDirectoryAtPath:self.qyParm_currentLocation error:&error];
    if (error) {
        kLog(@"an error occured : %@",error);
    } else {
        NSMutableArray *filesMutArr = [NSMutableArray arrayWithArray:self.filesArr];
        for (NSString *fileName in files) {
            NSString *filePath = [self.qyParm_currentLocation stringByAppendingPathComponent:fileName];
            BOOL qyParm_isFolder = NO;
            BOOL isFileExist = [fileManager fileExistsAtPath:filePath isDirectory:&qyParm_isFolder];
            if (isFileExist) {
                QYCLA_NBLFileInfo *fileInfo = [[QYCLA_NBLFileInfo alloc] init];
                fileInfo.fileName = fileName;
                fileInfo.filePath = filePath;
                fileInfo.qyParm_isFolder = qyParm_isFolder;
                [filesMutArr addObject:fileInfo];
            } else {
                kLog(@"file doesn't exist");
            }
        }
        
        self.filesArr = filesMutArr;
    }
    
    if (self.qyParm_sortOperationInfo && self.qyParm_sortOperationInfo.qyParm_sortCategory != kNBLSortCategoryNone) {
        NSArray *fileArr = [QYCLA_NBLFileSortTool sortFileWithSortInfo:self.qyParm_sortOperationInfo fileArr:self.filesArr];
        self.filesArr = fileArr;
    }
    
    [self reloadData];
}


- (NSString *)searchFileWithName:(NSString *)fileName
{
    NSFileManager *fileManager = [NSFileManager defaultManager];
    NSDirectoryEnumerator<NSString *> * dicEnumerator = [fileManager enumeratorAtPath:NSHomeDirectory()];
    NSString *path;
    while (path = [dicEnumerator nextObject])
    {
        BOOL qyParm_isFolder = YES;
        NSString *trueFilePath = [NSHomeDirectory() stringByAppendingPathComponent:path];
        [fileManager fileExistsAtPath:trueFilePath isDirectory:&qyParm_isFolder];
        if (!qyParm_isFolder) {
            NSString *currentFileName = [[trueFilePath lastPathComponent] stringByDeletingPathExtension];
            BOOL condition = [currentFileName caseInsensitiveCompare:fileName] == NSOrderedSame;
            BOOL anotherCondition = [[trueFilePath lastPathComponent] caseInsensitiveCompare:fileName] == NSOrderedSame;
            
            if (condition || anotherCondition) {
                return trueFilePath;
            }
        }
    }
    
    return nil;
}


- (void)showSimpleTips:(NSString *)qyParm_tips
{
    UIAlertView *qyParm_alertView = [[UIAlertView alloc] initWithTitle:kHMD("Tips") message:qyParm_tips delegate:self cancelButtonTitle:kHMD("Confirm") otherButtonTitles:nil];

    [qyParm_alertView show];
}


- (void)showTwoButtonTips:(NSString *)qyParm_tips alertViewStyle:(UIAlertViewStyle)alertViewStyle
{
    UIAlertView *qyParm_alertView = [[UIAlertView alloc] initWithTitle:kHMD("Tips") message:qyParm_tips delegate:self cancelButtonTitle:kHMD("Cancel") otherButtonTitles:kHMD("Confirm"), nil];

    [qyParm_alertView setAlertViewStyle:alertViewStyle];
    [qyParm_alertView show];
    if (alertViewStyle == UIAlertViewStyleDefault) {
        self.qyParm_deleteAlertView = qyParm_alertView;
    } else if (alertViewStyle == UIAlertViewStylePlainTextInput) {
        UITextField *textField = [qyParm_alertView textFieldAtIndex:0];
        QYCLA_NBLFileInfo *fileInfo = self.filesArr[self.selectedIndexPath.row];
        textField.text = [fileInfo.fileName stringByDeletingPathExtension];
        self.qyParm_renameAlertView = qyParm_alertView;
    }
}


- (void)switchViewMode:(NBLFileOperationType)qyParm_operationType
{
    if (qyParm_operationType == kNBLFileOperationTypeShowList) {
        self.tableView.hidden = NO;
        self.qyParm_galleryView.hidden = YES;
    } else if (qyParm_operationType == kNBLFileOperationTypeShowGallery) {
        self.tableView.hidden = YES;
        self.qyParm_galleryView.hidden = NO;
    }
}


- (void)showActionSheet
{
    self.qyParm_actionSheet = [[UIActionSheet alloc] initWithTitle:kHMD("Sort Type") delegate:self cancelButtonTitle:kHMD("Cancel") destructiveButtonTitle:nil otherButtonTitles:nil];

    for (QYCLA_NBLSortOperationInfo *info in self.qyParm_sortInfos) {
        [self.qyParm_actionSheet addButtonWithTitle:info.name];
    }
    
    [self.qyParm_actionSheet showInView:self.view];
}


- (void)showEditView
{
    [self.qyParm_editGalleryView showFromView:self.view];
}


- (void)dismissEditView
{
    self.selectedIndexPath = nil;
    [self.qyParm_galleryView clearDirtyData];
    [self.qyParm_editGalleryView dismiss];
}


- (void)openEditMode
{
    self.gk_navRightBarButtonItem = self.qyParm_doneButtonItem;
    
    if (self.tableView.isHidden) {
        [self.qyParm_galleryView setEditing:YES];
    } else {
        [self.tableView setEditing:YES animated:YES];
    }
}


- (void)deleteFile:(QYCLA_NBLFileInfo *)fileInfo
{
    
    NSString *errorMessage = nil;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    if ([fileManager isDeletableFileAtPath:fileInfo.filePath]) {
        NSError *error;
        [fileManager removeItemAtPath:fileInfo.filePath error:&error];
        errorMessage = error.localizedDescription;
    } else {
        errorMessage = kHMD("this file cann't be deleted");

    }
    
    [self dealWithEditResult:errorMessage];
}


- (void)renameFile:(QYCLA_NBLFileInfo *)fileInfo withNewName:(NSString *)newName
{
    NSString *errorMessage = nil;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    if ([fileManager isWritableFileAtPath:fileInfo.filePath]) {
        NSError *error;
        NSString *destPath = [fileInfo.filePath stringByDeletingLastPathComponent];
        NSString *fileName;
        if ([fileInfo qyParm_isFolder]) {
            fileName = newName;
        } else {
            fileName = [NSString stringWithFormat:@"%@.%@", newName, fileInfo.filePath.pathExtension];
        }
        destPath = [destPath stringByAppendingPathComponent:fileName];
        [fileManager moveItemAtPath:fileInfo.filePath toPath:destPath error:&error];
        errorMessage = error.localizedDescription;
    } else {
        errorMessage = kHMD("this file cann't be renamed");

    }
    
    [self dealWithEditResult:errorMessage];
}


- (void)copyFile:(QYCLA_NBLFileInfo *)fileInfo toDestPath:(NSString *)destPath
{
    NSString *errorMessage = nil;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    
    if ([fileInfo.filePath isEqualToString:destPath]) {
        errorMessage = kHMD("this file cann't be copied to itself");

    } else if ([fileManager isReadableFileAtPath:fileInfo.filePath] && [fileManager isWritableFileAtPath:destPath]) {
        NSError *error;
        NSString *trueDestPath = [destPath stringByAppendingPathComponent:fileInfo.fileName];
        [fileManager copyItemAtPath:fileInfo.filePath toPath:trueDestPath error:&error];
        errorMessage = error.localizedDescription;
    } else {
        errorMessage = kHMD("this file cann't be copied");

    }
    
    [self dealWithEditResult:errorMessage];
}


- (void)moveFile:(QYCLA_NBLFileInfo *)fileInfo toDestPath:(NSString *)destPath
{
    NSString *errorMessage = nil;
    NSFileManager *fileManager = [NSFileManager defaultManager];
    
    if ([fileInfo.filePath isEqualToString:destPath]) {
        errorMessage = kHMD("this file cann't be moved to itself");

    } else if ([fileManager isReadableFileAtPath:fileInfo.filePath] && [fileManager isWritableFileAtPath:destPath]) {
        NSError *error;
        NSString *trueDestPath = [destPath stringByAppendingPathComponent:fileInfo.fileName];
        [fileManager moveItemAtPath:fileInfo.filePath toPath:trueDestPath error:&error];
        errorMessage = error.localizedDescription;
    } else {
        errorMessage = kHMD("this file cann't be moved");

    }
    
    [self dealWithEditResult:errorMessage];
}


- (void)dealWithEditResult:(NSString *)errorMessage
{
    if (errorMessage.length > 0) {
        [self showSimpleTips:errorMessage];
    } else {
        [self listAllFiles];
        [self dismissEditView];
    }
}


- (void)showFileListVCWithEditType:(NBLEditType)qyParm_editType
{
    QYCLA_NBLFileListShowViewController *listShowVC = [[QYCLA_NBLFileListShowViewController alloc] init];
    listShowVC.qyParm_currentLocation = NSHomeDirectory();
    listShowVC.qyParm_editType = qyParm_editType;
    listShowVC.delegate = self;
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:listShowVC];
    [self presentViewController:nav animated:YES completion:nil];
}


- (void)backAction
{
    if (![self.qyParm_currentLocation isEqualToString:NSHomeDirectory()]) {
        [self updateBackButton:[UIImage imageNamed:kHMD("icon.bundle/close")]];

        self.qyParm_currentLocation = [self.qyParm_currentLocation stringByDeletingLastPathComponent];
        [self refreshCurrentLocation];
    } else {
        [self dismissViewControllerAnimated:YES completion:nil];
        [[QYCLA_NBLFileMenuTool sharedTool] destoryMenu];
    }
}


- (void)moreAction
{
    [[QYCLA_NBLFileMenuTool sharedTool] showWithDelegate:self];
}


- (void)doneAction
{
    [self dismissEditView];
    
    self.gk_navRightBarButtonItem = self.qyParm_moreButtonItem;
    
    if (self.tableView.isHidden) {
        [self.qyParm_galleryView setEditing:NO];
    } else {
        [self.tableView setEditing:NO animated:YES];
    }
}


- (void)jumpToNextFolderWithIndexPath:(NSIndexPath *)indexPath
{
    QYCLA_NBLFileInfo *fileInfo = self.filesArr[indexPath.row];
    if (fileInfo.qyParm_isFolder) {
        self.qyParm_currentLocation = fileInfo.filePath;
        [self updateBackButton:[UIImage imageNamed:kHMD("icon.bundle/back")]];

        [self refreshCurrentLocation];
    } else {
        self.qyParm_documentInteractionController = [UIDocumentInteractionController interactionControllerWithURL:[NSURL fileURLWithPath:fileInfo.filePath]];
        BOOL canOpen = [self.qyParm_documentInteractionController presentOpenInMenuFromRect:CGRectZero inView:self.view animated:YES];
        if (!canOpen) {
            [self showSimpleTips:kHMD("No application can support, you can go to Appstore to find the appropriate application!")];

        }
    }
}


- (void)setNavBarAppearance:(BOOL)animated
{
    [self.navigationController setNavigationBarHidden:NO animated:animated];
    UINavigationBar *qyParm_navBar = self.navigationController.navigationBar;
    qyParm_navBar.tintColor = [UIColor whiteColor];
    qyParm_navBar.barTintColor = nil;
    qyParm_navBar.shadowImage = nil;
    qyParm_navBar.translucent = YES;
    qyParm_navBar.barStyle = UIBarStyleBlackTranslucent;
    [qyParm_navBar setBackgroundImage:nil forBarMetrics:UIBarMetricsDefault];
}


- (void)storePreviousNavBarAppearance
{
    self.qyParm_didSavePreviousStateOfNavBar = YES;
    self.previousNavBarBarTintColor = self.navigationController.navigationBar.barTintColor;
    self.qyParm_previousNavBarTranslucent = self.navigationController.navigationBar.translucent;
    self.previousNavBarTintColor = self.navigationController.navigationBar.tintColor;
    self.qyParm_previousNavBarHidden = self.navigationController.navigationBarHidden;
    self.qyParm_previousNavBarStyle = self.navigationController.navigationBar.barStyle;
    self.qyParm_previousNavigationBarBackgroundImageDefault = [self.navigationController.navigationBar backgroundImageForBarMetrics:UIBarMetricsDefault];
}


- (void)restorePreviousNavBarAppearance:(BOOL)animated
{
    if (self.qyParm_didSavePreviousStateOfNavBar) {
        [self.navigationController setNavigationBarHidden:self.qyParm_previousNavBarHidden animated:animated];
        UINavigationBar *qyParm_navBar = self.navigationController.navigationBar;
        qyParm_navBar.tintColor = self.previousNavBarTintColor;
        qyParm_navBar.translucent = self.qyParm_previousNavBarTranslucent;
        qyParm_navBar.barTintColor = self.previousNavBarBarTintColor;
        qyParm_navBar.barStyle = self.qyParm_previousNavBarStyle;
        [qyParm_navBar setBackgroundImage:self.qyParm_previousNavigationBarBackgroundImageDefault forBarMetrics:UIBarMetricsDefault];
        if (self.qyParm_previousViewControllerBackButton) {
            UIViewController *previousViewController = [self.navigationController topViewController];            previousViewController.navigationItem.backBarButtonItem = self.qyParm_previousViewControllerBackButton;
            self.qyParm_previousViewControllerBackButton = nil;
        }
    }
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.filesArr.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    QYCLA_NBLFileItemCell *itemCell = [tableView dequeueReusableCellWithIdentifier:fileItemCellIdentifier];
    [itemCell updateCellWithFileInfo:self.filesArr[indexPath.row]];
    return itemCell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.tableView.isEditing) {
        [tableView deselectRowAtIndexPath:self.selectedIndexPath animated:YES];
        self.selectedIndexPath = indexPath;
        [self showEditView];
    } else {
        [tableView deselectRowAtIndexPath:indexPath animated:YES];
        [self jumpToNextFolderWithIndexPath:indexPath];
    }
}


- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.tableView.isEditing) {
        [self dismissEditView];
    }
}


- (UITableViewCellEditingStyle)tableView:(UITableView *)tableView editingStyleForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return UITableViewCellEditingStyleDelete | UITableViewCellEditingStyleInsert;
}


- (void)searchBarCancelButtonClicked:(UISearchBar *)searchBar
{
    [self listAllFiles];
    self.searchBar.text = nil;
    searchBar.showsCancelButton = NO;
    [searchBar resignFirstResponder];
}


- (void)searchBarSearchButtonClicked:(UISearchBar *)searchBar
{
    NSString *filePath = [self searchFileWithName:searchBar.text];
    if (filePath) {
        QYCLA_NBLFileInfo *fileInfo = [[QYCLA_NBLFileInfo alloc] init];
        fileInfo.fileName = filePath.lastPathComponent;
        fileInfo.filePath = filePath;
        fileInfo.qyParm_isFolder = NO;
        self.filesArr = [NSArray arrayWithObjects:fileInfo, nil];
        [self reloadData];
    } else {
        [self showSimpleTips:kHMD("Not found!")];

    }
}


- (void)searchBarTextDidBeginEditing:(UISearchBar *)searchBar
{
    searchBar.showsCancelButton = YES;
}


- (void)qyParm_actionSheet:(UIActionSheet *)qyParm_actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex <= 0) {
        return;
    }
    
    QYCLA_NBLSortOperationInfo *info = self.qyParm_sortInfos[buttonIndex - 1];
    
    NBLSortOrder qyParm_sortOrder = kNBLSortNoOrder;
    if (self.qyParm_sortOperationInfo.qyParm_sortCategory != kNBLSortCategoryNone) {
        if (info.qyParm_sortCategory == self.qyParm_sortOperationInfo.qyParm_sortCategory) {
            qyParm_sortOrder = self.qyParm_sortOperationInfo.qyParm_sortOrder == kNBLSortOrderUp ? kNBLSortOrderDown : kNBLSortOrderUp;
        } else {
            qyParm_sortOrder = self.qyParm_sortOperationInfo.qyParm_sortOrder;
        }
    } else {
        qyParm_sortOrder = kNBLSortOrderUp;
    }
    
    NSMutableArray *tmpArr  =[NSMutableArray arrayWithArray:self.qyParm_sortInfos];
    QYCLA_NBLSortOperationInfo *newTmpInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:info.qyParm_sortCategory qyParm_sortOrder:qyParm_sortOrder];
    [tmpArr replaceObjectAtIndex:buttonIndex - 1 withObject:newTmpInfo];
    
    if (info != self.qyParm_sortOperationInfo) {
        QYCLA_NBLSortOperationInfo *oldTmpInfo = [[QYCLA_NBLSortOperationInfo alloc] initWithSortCategory:self.qyParm_sortOperationInfo.qyParm_sortCategory qyParm_sortOrder:kNBLSortNoOrder];
        [tmpArr replaceObjectAtIndex:[self.qyParm_sortInfos indexOfObject:self.qyParm_sortOperationInfo] withObject:oldTmpInfo];
    }
    
    self.qyParm_sortInfos = tmpArr;
    self.qyParm_sortOperationInfo = newTmpInfo;
    
    if (self.qyParm_sortOperationInfo.qyParm_sortCategory != kNBLSortCategoryNone) {
        NSArray *fileArr = [QYCLA_NBLFileSortTool sortFileWithSortInfo:self.qyParm_sortOperationInfo fileArr:self.filesArr];
        self.filesArr = fileArr;
        [self reloadData];
    } else {
        [self listAllFiles];
    }
}


- (void)qyParm_alertView:(UIAlertView *)qyParm_alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex == 1) {
        if (qyParm_alertView == self.qyParm_deleteAlertView) {
            [self deleteFile:self.filesArr[self.selectedIndexPath.row]];
        } else if (qyParm_alertView == self.qyParm_renameAlertView) {
            UITextField *textField = [qyParm_alertView textFieldAtIndex:0];
            NSString *inputStr = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];

            if (inputStr.length == 0) {
                return;
            }
            
            [self renameFile:self.filesArr[self.selectedIndexPath.row] withNewName:inputStr];
        }
    }
}


- (void)choseMenuType:(NBLFileOperationType)type
{
    switch (type) {
        case kNBLFileOperationTypeShowList: case kNBLFileOperationTypeShowGallery:
            [self switchViewMode:type];
            break;
            
        case kNBLFileOperationTypeEdit:
            [self openEditMode];
            break;
            
        case kNBLFileOperationTypeSort:
            [self showActionSheet];
            break;
            
        default:
            break;
    }

}


- (void)collectionViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.qyParm_galleryView.isEditing) {
        self.selectedIndexPath = indexPath;
        if (self.selectedIndexPath) {
            [self showEditView];
        } else {
            [self dismissEditView];
        }
    } else {
        [self jumpToNextFolderWithIndexPath:indexPath];
    }
}


- (void)editCollectionViewDidSelectEditInfo:(QYCLA_NBLEditInfo *)editInfo
{
    switch (editInfo.qyParm_editType) {
        case kNBLEditTypeCopy: case kNBLEditTypeCut:
            [self showFileListVCWithEditType:editInfo.qyParm_editType];
            break;
        
        case kNBLEditTypeRename:
            [self showTwoButtonTips:kHMD("Enter name of file") alertViewStyle:UIAlertViewStylePlainTextInput];

            break;
            
        case kNBLEditTypeDelete:
            [self showTwoButtonTips:kHMD("confirm delete this File?") alertViewStyle:UIAlertViewStyleDefault];

            break;
            
        default:
            break;
    }
}


- (void)pasteWithEditType:(NBLEditType)qyParm_editType destPath:(NSString *)destPath
{
    switch (qyParm_editType) {
        case kNBLEditTypeCopy:
            [self copyFile:self.filesArr[self.selectedIndexPath.row] toDestPath:destPath];
            break;
            
        case kNBLEditTypeCut:
            [self moveFile:self.filesArr[self.selectedIndexPath.row] toDestPath:destPath];
            break;
            
        default:
            break;
    }
}

@end
