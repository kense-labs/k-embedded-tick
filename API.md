# 计时节拍换算接口草案

建议导入名为 `embedded_tick`。以下为讨论用伪签名，未承诺 K ABI。

```text
elapsed_ticks(input, options) -> Result
tick_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 设备模型和时钟节拍，首个夹具使用「为计时节拍换算构造最小有效设备模型和时钟节拍，调用 elapsed_ticks。对照组覆盖计数器跨回绕点和重启」 |
| 成功 | 返回状态与输出，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。异常复位后只读取完整记录 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
