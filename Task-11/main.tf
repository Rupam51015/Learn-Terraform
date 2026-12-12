resource "aws_kinesis_stream" "xfusion-stream" {
    name = "xfusion-stream"
    retention_period = 48

    shard_level_metrics = [
        "IncomingBytes",
        "OutgoingBytes",
    ]

    stream_mode_details {
        stream_mode = "ON_DEMAND"
    }
}