import * as chai from "chai"
import * as chaiAsPromised from "chai-as-promised"
import * as sinonChai from "sinon-chai"
import * as winston from "winston"

chai.use(sinonChai)
chai.use(chaiAsPromised) // should be last
winston.remove(winston.transports.Console)

import "../src/actions/index"

import "./test_action_request"
import "./test_action_response"
import "./test_actions"
import "./test_hub_utils"
import "./test_json_detail_stream"
import "./test_server_security"
import "./test_smoke"

import "../src/actions/queueaction/test_queue_action"
import "../src/actions/rudderstack/test_rudderstack"
import "../src/actions/rudderstack/test_rudderstack_delivery"
import "../src/actions/rudderstack/test_rudderstack_group"
import "../src/actions/rudderstack/test_rudderstack_track"
