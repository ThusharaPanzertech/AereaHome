//
//  TMRTCModule.h
//  TMRTC
//
//  Created by Benson on 2022/2/11.
//  Copyright © 2022 Benson. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/**
 命令操作结果回调
  operation 1表示远程开门，即用户在通话页面点击了开门按钮，上层需另外执行远程开门功能
*/
typedef void (^CommandCallback)(int operation);

/**
  结果回调
  errCode: 操作的结果，非0则为异常状态。 msg：对结果的说明
 */
typedef void (^ResultCallback)(int errCode, NSString *msg);

@interface TMRTCModule : NSObject

/**
   呼叫
 */
+(void)callEnterRoom:(NSString *)url appId:(NSString *)appId userId:(int)userId devSn:(NSString *)devSn name:(NSString *)name viewcontroller:(UIViewController *)vc onCommand:(CommandCallback)commandCallback onResult:(ResultCallback)resultCallback;

/**
   获取最近来电消息
 */
+(void)getRecentCall:(NSString *)url appId:(NSString *)appId userId:(int)userId viewcontroller:(UIViewController *)vc onCommand:(CommandCallback)commandCallback onResult:(ResultCallback)resultCallback;

/**
 初始化提示参数
 */
+(void)initializationSettings:(NSDictionary *)param;

/**
显示加载框和提示内容
 */
+(void)showWaiting:(NSString *)content;

/**
 关闭加载框
 */
+(void)closeWaiting;

/**
 显示提示语
 */
+(void)showToast:(NSString *)content;

/**
 是否显示自己的图像
 */
+(void)setIsDisplayme:(BOOL)display;

@end

NS_ASSUME_NONNULL_END
