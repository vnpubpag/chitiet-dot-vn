<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/>
 <xsl:template name="tkhaiFooter_24DK_TCT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<br/><span>Người nộp thuế cam kết về tính chính xác, trung thực và hoàn toàn chịu trách nhiệm trước pháp luật về nội dung của văn bản này./.</span>
	<br/>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>Nơi nhận:</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					- CQT quản lý;<br/> <br/>
					- Lưu: VT
				</td>
				<td colspan="1" width="30%">
				<lable/>
					<!--<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>-->
				</td>
				<xsl:if test="$kskthue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b>
					<br/>
					<i>(Ký, ghi rõ họ, tên)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template> 
  
<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		
<style type="text/css">
.box_common_content1 {
	border-left: 1px solid #D8ECFF;
	border-right: 1px solid #D8ECFF;
	padding: 10px 10px 10px 10px;
	background-color: white;
	width: 100%;
}

.div-cbt {
	border: solid 1px #ccc;
}

.parent-div div {
	/* border: solid 1px #ccc; */
	/* min-height: 100px; */
	padding: 5px;
}

.dv-ngay-nhan span {
	width: 25px !important;
	height: 25px !important;
	display: inline-block;
	border: solid 1px #555;
}

.div-ngay-nhan {
	border: solid 1px #444 !important;
	height: auto;
}

.form-ctl-2.dv-lvl2.has-cbt&gt;div {
	padding: 0px 10px !important;
}

label.lbl-noi-nhan {
	text-align: left !important;
	width: 100%;
	padding-left: 12px;
}

label {
	font-weight: normal !important;
}

label.lbl-cbt {
	font-weight: bold !important;
}

label.lbl-ngay-nhan {
	display: block;
}

.dv-ngay-nhan {
	margin: 25px 0px 5px 0px;
	border: unset !important;
}

.dv-chxh.tal-c label {
	display: block;
	margin-bottom: unset;
}

.f-bold {
	font-weight: bold !important;
}

.dv-mau-so {
	border: solid 1px #444 !important;
}

.dv-chxh .h4-ten-tkhai {
	text-transform: uppercase;
	margin-top: 15px !important;
}

.cb-to-chuc span.check-box {
	display: inline-block;
	margin: 0px 10px;
}

.dv-mst-cqt-ghi .lbl-mst-cqt-ghi {
	padding-right: 22px;
}

.dv-mst-cqt-ghi .lbl-cqt-ghi {
	padding-left: 20px;
}

.dv-mst-cqt-ghi label {
	margin-bottom: 0px !important;
}

.dv-mst-cqt-ghi {
	padding: 10px 0px;
/* 	border: solid 1px #444 !important; */
}

.cb-to-chuc {
	padding: 10px 0px;
}

.dv-title div {
	text-align: center;
	width: 100%;
}

.tc.f-bold {
	border: solid 1px #444 !important;
	width: 24%;
	margin-left: 5px;
	height: 82px;
}

.tc.f-bold div {
	border: solid 1px #444 !important;
}

.tc.f-bold div label {
	font-weight: bold !important;
}

.w-100 {
	width: 100%;
}

.w-50 {
	width: 50%;
}

.dv-lvl12 .col-md-12 input {
	width: 28%;
}

.dv-lvl2.dv-ct-13 .form-ctl-2.dv-lvl2 .col-md-12 {
	padding: 0px 10px 0px 0px !important;
}

.dv-ct-14e .col-md-6.no-p,.dv-ct-14 .col-md-6.no-p {
	padding: 0px !important;
}

.div-view {
	display: inline-block;
}

.div-hidden {
	display: none;
}

.dkt-phu-luc {
	width: 100%;
	float: left;
	margin: 15px 0px;
}

.dkt-phu-luc span {
	margin: 0px 5px;
	text-decoration: underline;
	font-size: 13px;
	font-weight: bold;
	color: #0e60c5;
}

.dkt-phu-luc span.active {
	color: #333;
	text-decoration: none;
}
body, div, td, span, input, select, p {

    font-family: Times New Roman, Helvetica, sans-serif;
    font-size: 14px !important;

}
span.font-size {
 	font-size: 13px !important;
 	font-weight: bold !important;
}
span.font-size-14 {
 	font-size: 14px !important;
 	font-weight: bold !important;
}
.box_common_content.dky-thue {

    display: table;
    box-shadow: 0px 0px 15px #ccc;
    width: 936px;
    padding: 15px 20px;
    margin: 0 auto;
    float: none;

}
.dv-mst-cqt-ghi .lbl-cqt-ghi {
	padding-left: 20px;
	font-size: 10px;
}
.dv-mau-so-05dk {
	border: solid 1px #444 !important;
	text-align: center;	
}
.dv-mau-so-03dk {
   border: solid 1px #444 !important;
	text-align: center;	
}
.tc.f-bold-05dk {
	border: solid 1px #444 !important;
	width: 23.5%;
	margin-left: 5px;
 	margin-top: 45px;
	height: auto;
}
.dv-ngay-nhan-05dk {
/* 	margin: 25px 0px 5px 0px; */
	border: unset !important;
}

body,.box_common_content.dky-thue,.box_common_content.dky-thue .frm_inputCtl,.box_common_content.dky-thue .frm_inputCtl form
	{
	width: 100%;
	float: left;
}

.tieudelon.v2 img {
	width: 20px;
	height: 20px;
	padding: 0px;
	margin-left: 15px;
}

.tieudelon.v2 span.text_tt label.tree-tieude {
	color: #777;
	font-weight: normal;
}

.tieudelon.v2 {
	height: 27px;
}

.box_common_content.dky-thue {
	width: 100%;
	float: left;
}

.dky-thue {
	margin-top: 10px;
	color: #333 !important;
	font-size: 13px;
}

.tieudelon.v2 span.text_tt label {
	font-style: italic;
}

.parent-div input[type="text"],.parent-div select {
	height: 27px;
	border-radius: 2px;
	font-size: 13px;
	height: 27px;
	border-radius: 2px;
	font-size: 13px;
	border-color: #bbb;
	background: none;
}

.form-group {
	width: 100%;
	float: left;
}

label.col-md-3.control-label {
	height: 27px !important;
	line-height: 27px;
	margin: 0px;
}

.tal-r {
	text-align: right;
}

.tal-l {
	text-align: left;
}

.tal-c {
	text-align: center;
}

.btn-dky-thue {
	height: 27px;
	border-radius: 2px !important;
	line-height: 1px !important;
	font-size: 13px !important;
	font-weight: bold !important;
	border: solid 1px #77aff5 !important;
	color: #01405d !important;
}

.btn-gr {
	width: 100%;
	float: left;
	text-align: center;
}

.div-chon-dt {
	margin-top: 15px;
}

.dky-thue input.empty-error {
	border: solid 1px red;
}

.lbl-error {
	color: red;
}

.box_common_content.dky-thue .frm_inputCtl form .parent-div {
	padding: 0px;
}

.no-p {
	padding: 0px !important;
}

.form-ctl-2 {
	width: 100%;
	float: left;
	padding: 0px !important;
}

.form-ctl-2 label {
	margin-bottom: 0px;
	padding-left: 0px !important;
}

.form-ctl-2.dv-lvl1 div {
	padding: 0px 30px 0px 0px !important;
}

.form-ctl-2.dv-lvl2 div,.form-ctl-2 div.not-child {
	padding: 0px 35px 0px 0px !important;
}

.form-ctl-2 div.not-child {
	padding: 0px 20px 0px 0px !important;
}

.parent-ctrl-2 label.lbl-title-ctrl-2 {
	font-weight: bold !important;
	color: #0d50a1;
}

.parent-ctrl-2 label.lbl-title-ctrl-2aa {
	font-weight: bold !important;
	color: #0d50a1;
	width: 20%
}

.form-ctl-2.dv-lvl1 label {
	font-weight: bold !important;
}

.form-ctl-2.dv-lvl2 {
	margin: 2px 0px 2px 10px;
}

label.lbl-title-ctrl-3 {
	display: block;
	padding-left: 10px;
	font-weight: bold !important;
	margin-bottom: 0px;
}

.parent-ctrl-2 .lbl-title-ctrl-4 {
	padding-left: 20px !important;
}

.lbl-title-ctrl-4 {
	height: 27px;
	line-height: 27px;
}

.ctrl-3-db {
	width: 46%;
}

.form-ctrl-lvl3 {
	margin-bottom: 3px;
}

.dv-ct-10 .col-md-3 label {
	/* Chrome */
	display: contents;
	/* IE */
	/* display: ruby-base-container; */
}

label.active-tieude {
	font-weight: bold !important;
}

.list-cbx label {
	/* Chrome */
	display: contents;
	/* IE */
	/* display:  ruby-base-container; */
}

.list-cbx {
	margin: 3px 0px;
}

.div-cbt {
	border: solid 1px #ccc;
}

.form-control[disabled],.form-control[readonly],fieldset[disabled] .form-control
	{
	background-color: #eee !important;
	opacity: 1;
}

.col-md-1,.col-md-2,.col-md-3,.col-md-4,.col-md-5,.col-md-6,.col-md-7,.col-md-8,.col-md-9,.col-md-10,.col-md-11,.col-md-12
	{
	float: left;
}

.col-md-12 {
	width: 100%;
}

.col-md-11 {
	width: 91.66666667%;
}

.col-md-10 {
	width: 83.33333333%;
}

.col-md-9 {
	width: 75%;
}

.col-md-8 {
	width: 66.66666667%;
}

.col-md-7 {
	width: 58.33333333%;
}

.col-md-6 {
	width: 50%;
}

.col-md-5 {
	width: 41.66666667%;
}

.col-md-4 {
	width: 33.33333333%;
}

.col-md-3 {
	width: 25%;
}

.col-md-2 {
	width: 16.66666667%;
}

.col-md-1 {
	width: 8.33333333%;
}

.col-md-pull-12 {
	right: 100%;
}

.col-md-pull-11 {
	right: 91.66666667%;
}

.col-md-pull-10 {
	right: 83.33333333%;
}

.col-md-pull-9 {
	right: 75%;
}

.col-md-pull-8 {
	right: 66.66666667%;
}

.col-md-pull-7 {
	right: 58.33333333%;
}

.col-md-pull-6 {
	right: 50%;
}

.col-md-pull-5 {
	right: 41.66666667%;
}

.col-md-pull-4 {
	right: 33.33333333%;
}

.col-md-pull-3 {
	right: 25%;
}

.col-md-pull-2 {
	right: 16.66666667%;
}

.col-md-pull-1 {
	right: 8.33333333%;
}

.col-md-pull-0 {
	right: auto;
}

.col-md-push-12 {
	left: 100%;
}

.col-md-push-11 {
	left: 91.66666667%;
}

.col-md-push-10 {
	left: 83.33333333%;
}

.col-md-push-9 {
	left: 75%;
}

.col-md-push-8 {
	left: 66.66666667%;
}

.col-md-push-7 {
	left: 58.33333333%;
}

.col-md-push-6 {
	left: 50%;
}

.col-md-push-5 {
	left: 41.66666667%;
}

.col-md-push-4 {
	left: 33.33333333%;
}

.col-md-push-3 {
	left: 25%;
}

.col-md-push-2 {
	left: 16.66666667%;
}

.col-md-push-1 {
	left: 8.33333333%;
}

.col-md-push-0 {
	left: auto;
}

.col-md-offset-12 {
	margin-left: 100%;
}

.col-md-offset-11 {
	margin-left: 91.66666667%;
}

.col-md-offset-10 {
	margin-left: 83.33333333%;
}

.col-md-offset-9 {
	margin-left: 75%;
}

.col-md-offset-8 {
	margin-left: 66.66666667%;
}

.col-md-offset-7 {
	margin-left: 58.33333333%;
}

.col-md-offset-6 {
	margin-left: 50%;
}

.col-md-offset-5 {
	margin-left: 41.66666667%;
}

.col-md-offset-4 {
	margin-left: 33.33333333%;
}

.col-md-offset-3 {
	margin-left: 25%;
}

.col-md-offset-2 {
	margin-left: 16.66666667%;
}

.col-md-offset-1 {
	margin-left: 8.33333333%;
}

.col-md-offset-0 {
	margin-left: 0;
}

.dv-chxh.tal-c label {
	display: block;
	margin-bottom: unset;
}

.f-bold {
	font-weight: bold !important;
}

label {
    word-break: break-word;
}
label.tick-x.ct0 {
text-align: center;
    border: solid 1px #333;
    font-weight: bold !important;
    min-width: 15px;
    max-height: 15px;
    margin-right: 5px;
    line-height: 14px;
    display: inline-block;
}
input[type="text"] {
    border-color: #eee !important;
}
.parent-ctrl-2 label.lbl-title-ctrl-2 {
    color:  #333 !important;
}
.dv-title {
    width: 100%;
    float: left;
}
.div-ngay-nhan {
    height: 120px;
}
label.comment-label {
    font-weight: bold !important;
    margin-top: 15px;
    font-style: italic;
}
.dv-mau-so div {
    vertical-align: middle;
    display: table-cell;
}
label.txt-ten-tkhai {
    padding-top: 20px;
}

.dv-chxh {
    height: 120px;
}
.dv-mau-so {
    height: 120px;
    display: table;
}
.mst-ghi-child {
    width: 90%;
    margin: 0 auto;
    border: solid 1px #444;
    padding-bottom: 15px !important;
}

.dv-mst-cqt-ghi {
    border: 0px !important;
}
.dv-ngay-nhan span {
    border-top: 0px;
}
.dv-mst-cqt-ghi .lbl-cqt-ghi {
    padding-left: 0px;
}
.ct0 {
    margin: 5px 0px;
    text-align: center;
}

.ct0 span {
    margin: 5px 0px 0px 0px;
}
label.lbl-mst-cqt-ghi {
    padding-right: 20px !important;
    font-size: 12px;
}
.div-tkhai-xslt.col-md-12 {
    padding: 0px 15px;
}
.parent-100 {
	margin-top: 15px;
    border: solid 1px #444;
    padding: 5px 0px 0px 0px;
}
.parent-50 {
	margin-top: 10px;
    border: solid 1px #444;
    padding: 5px 0px 0px 0px;
}
label.parent-label {
    width: 100%;
    font-weight: bold !important;
    border-bottom: solid 1px #444;
   
}
label.content-label {
    padding: 0px 10px;
    margin-bottom: 0px;
    padding-top: 5px;
    min-height: 24px;
}
span.content-span{
	width: 100%;
    display: inline-block;
        padding: 0px 10px;
    margin-bottom: 0px;
    padding-top: 5px;
    min-height: 24px;
    border-bottom: solid 1px #444;
}
div span.content-span:last-child {
    border-bottom: 0px;
}
.parent-50 label.content-label {
    width: 100%;
    border-bottom: solid 1px #444;
}
.parent-50 label.content-label:last-child {
    border: 0px;
}
.div-tkhai-xslt div {
    padding-right: 0px;
    padding-left: 0px;
}
span.content-label-child {
    padding-left: 0px;
}
.parent-50.l-div {
    width: 49%;
    margin-right: 1%;
}
.parent-50.r-div {
    width: 49%;
    margin-left: 1%;
}
i {
    font-weight: normal;
}
label.parent-label.two-line {
    min-height: 37px;
}
label.parent-label.three-line {
    min-height: 55px;
}

label.content-label.two-line {
    min-height: 37px;
}
label.content-label.three-line {
    min-height: 55px;
}
label.content-label-lvl2 {
    width: 100%;
    padding: 0px 20px;
}
span.check-span {
    padding-left: 0;
}
.ct8-label{
	border-left: solid 1px #444;
    padding-left: 10px;
}
label.check-content {
    display: inline;
}

.parent-50.no-b2 label.content-label {
    border-right: solid 1px #444;
    border-left: solid 1px #444;
}

.parent-50.no-b2 label.content-label:last-child {
    border-bottom: solid 1px #444;
}
span.list-check span.check-span {
    margin-bottom: 10px;
}
.no-b {
    border-bottom: 0px !important;
}
.no-b2 {
    border: 0px !important;
}
span.content-span-lvl3 {
    width: 100%;
    display: inline-block;
    padding: 5px 20px;
}
span.span-mst span {
    width: 25px !important;
    height: 25px !important;
    display: inline-block;
    border: solid 1px #555;
    text-align: center;
    line-height: 25px;
    
}
label.content-label-lvl2 {
    min-height: 18px;
}
.chu-ky-div {
    text-align: center;
    padding: 10px 25px;
}

.chu-ky-div label.ngay, .comment-ky {
    font-style: italic;
}

.chu-ky-div label.content-ky {
    font-weight: bold !important;
    width: 100%;
}

.chu-ky-div {
    padding: 10px 25px !important;
}
.ct-l-margin label.content-label-lvl2 {
    padding-bottom: 5px;
}
.parent-50.no-b2 label.parent-label.no-b {
    padding-bottom: 0px !important;
    margin-bottom: 0px;
}
.col-md-12.sparent {
    padding-bottom: 0px !important;
}

.vl {
  border-bottom: 1px solid #444;
  height: 1px;
  width: 10%;
}

</style>

   <div class="ndungtkhai_div">
	<table class="ttinnnt_table">
	<tr><td>
	<div class="col-md-12 parent-div">
	
			<div class="dv-title">
				<table>
				   <tr>
						<td style="width:70%;text-align:center">
							<div class="col-md-3"> </div>
			            </td>
						<td style="width:30% ; vertical-align: top;" rowSpan="5" align="top">
							<div class="dv-mau-so" style="height: 80px;">
								<b>Mẫu số: 23/ĐK-TCT</b><br/>
								<i>(Ban hành kèm theo Thông tư số 105/2020/TT-BTC ngày
									03/12/2020
									của Bộ Tài chính)</i>
								
							</div>
						</td>
					</tr>
				</table>
			</div>
				
			<div class="dv-title">
				<div style="width:100%">
				 <table>
				   <tr>
					<td width="25%">
						<table>
							<tr>
							 <td align="center" border="1px">
								 <label class="f-bold">TÊN NGƯỜI NỘP THUẾ</label>
								 <br/>
								 <div class="vl" style="width:40% ; vertical-align: top;"/>
							 </td>
							</tr>
							<tr>
							 <td> </td>
							</tr>
							
							<tr>
							 <td align="left"><label class="lbl-noi-nhan">  Số:</label><xsl:value-of select="$tkchinh/so"/></td>
							</tr>
							<!--<tr>
							 <td align="left" ><label class="lbl-noi-nhan">&#160;&#160;Nơi nhận:................</label></td>
							</tr>-->
							</table>
					</td>
					<td>
						<table align="center">
						<tr>
							<td style="width:85%;text-align:center">
								<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
								<br/>-------------------------
								<br/>
								<label><i>, ngày <xsl:value-of select="substring($tkchinh/ngay,9,2)"/> tháng <xsl:value-of select="substring($tkchinh/ngay,6,2)"/> năm <xsl:value-of select="substring($tkchinh/ngay,0,5)"/> </i></label>
							</td>
						</tr>
				  </table>
					</td>
				   </tr>
				 </table>  
				  
				 
				</div>
				<!-- /Center title -->
			
			</div>
				<div class="col-md-12" style="text-align: center;">
					<label class="f-bold">THÔNG BÁO</label> 
					<br/>
						<xsl:if test="$tkchinh/nghiepVuTKhai = '02'"><label class="f-bold">Đăng ký tiếp tục hoạt động sau tạm ngừng hoạt động, kinh doanh trước thời hạn </label></xsl:if>
						<xsl:if test="$tkchinh/nghiepVuTKhai = '01'"><label class="f-bold">Đăng ký tạm ngừng hoạt động, kinh doanh  </label></xsl:if>
				</div>
				<!--<div class="col-md-12 no-p col-sm-offset-1" style="margin-top: 30px;  padding: 2px 0px 0px 20px !important">
					<label>Kính gửi: &#160;</label>
					<label><xsl:value-of select="$ttkthue/tenCQTQuanLy" /></label>
				</div>-->
		</div>
		
			<div class="col-md-12 full-header" style="margin-top: 30px; width:100%;">
				<div class="container-fluid">
					<div class="form-ctl-2 dv-lvl15" style="padding: 5px 0px !important">
						<div class="col-md-6">
							<label class="col-md-12">1. Tên người nộp thuế <i>(ghi theo tên NNT đã đăng ký thuế hoặc đăng ký doanh nghiệp)</i>:
							</label>
						</div>
						<div class="col-md-6">
							
								<label><xsl:value-of select="$ttkthue/tenNNT"/></label>
							
						</div>
					</div>
					
					<div class="form-ctl-2 dv-lvl15" style="padding: 5px 0px !important">
						<div class="col-md-6">
							<label class="col-md-12">2. Mã số thuế: </label>
						</div>
						<div class="col-md-6">
							
								<label><xsl:value-of select="$ttkthue/mst"/></label>
							
						</div>
					</div>
					<div class="form-ctl-2 dv-lvl15" style="padding: 5px 0px !important">
						<div class="col-md-6">
							<label class="col-md-12">3. Địa chỉ trụ sở chính <i>(ghi theo địa chỉ trụ sở của tổ chức đã đăng ký thuế hoặc của doanh nghiệp, hợp tác xã đã đăng ký doanh nghiệp, đăng ký hợp tác xã):</i>
							</label>
						</div>
						<div class="col-md-6">
							<label><xsl:value-of select="$tkchinh/diaChiTSChinh"/></label>
						</div>
					</div>
					<div class="form-ctl-2 dv-lvl15" style="padding: 5px 0px !important">
						<div class="col-md-6">
							<label class="col-md-12">4. Địa chỉ kinh doanh <i>(ghi địa chỉ kinh doanh của hộ kinh doanh, cá nhân kinh doanh đã đăng ký thuế)</i>:</label>
						</div>
						<div class="col-md-6">
							<xsl:if test="$tkchinh/DiaChiKD/soNha != ''"><label><xsl:value-of select="$tkchinh/DiaChiKD/soNha"/><!--, <xsl:value-of select="$tkchinh/DiaChiKD/tenPhuong" />, <xsl:value-of select="$tkchinh/DiaChiKD/tenQuan" />, <xsl:value-of select="$tkchinh/DiaChiKD/tenTinh" />--></label></xsl:if>
							<xsl:if test="$tkchinh/DiaChiKD/soNha = ''"/>
						</div>
					</div>
				<xsl:if test="$tkchinh/nghiepVuTKhai = '01'">
				<div class="form-ctl-2 dv-lvl15" style="padding: 5px 0px !important">
					<div class="col-md-6">
						<label class="col-md-12">5. Trường hợp tạm ngừng kinh doanh:</label>
					</div>
				</div>
				<div class="col-md-12" style="padding: 5px 0px 0px 10px !important">
					<div class="col-md-6">
						<label class="col-md-12">a) Thời gian tạm ngừng:</label>
					</div>
					<div class="col-md-6">
						<label><xsl:value-of select="$tkchinh/thoiGianTN"/></label>
						
					</div>
				</div>
				<div class="col-md-12" style="padding: 5px 0px 0px 10px !important">
					<div class="col-md-6">
						<label class="col-md-12">b) Thời điểm bắt đầu tạm ngừng: Ngày</label>
					</div>
					<div class="col-md-6">
						<xsl:if test="$tkchinh/tamNTuNgay = ''">
								</xsl:if>
								<xsl:if test="$tkchinh/tamNTuNgay != ''">
									<xsl:value-of select="ihtkk:stringDatetime($tkchinh/tamNTuNgay,'dd/mm/yyyy')"/>
						</xsl:if>	
						
					</div>
				</div>
				<div class="col-md-12" style="padding: 5px 0px 0px 10px !important">
					<div class="col-md-6">
						<label class="col-md-12">c) Thời điểm kết thúc tạm ngừng: Ngày</label>
					</div>
					<div class="col-md-6">
						<xsl:if test="$tkchinh/tamNKetThuc = ''">
						</xsl:if>
						<xsl:if test="$tkchinh/tamNKetThuc != ''">
							<xsl:value-of select="ihtkk:stringDatetime($tkchinh/tamNKetThuc,'dd/mm/yyyy')"/>
						</xsl:if>	
						
					</div>
				</div>
				<div class="col-md-12" style="padding: 5px 0px 0px 10px !important">
					<div class="col-md-6">
						<label class="col-md-12">d) Lý do tạm ngừng kinh doanh</label>
					</div>
					<div class="col-md-6" style="word-wrap:break-word; ">
						<label><xsl:value-of select="$tkchinh/lyDoTN"/></label>
						
					</div>
				</div>
				</xsl:if>
				<xsl:if test="$tkchinh/nghiepVuTKhai = '02'">
				<div class="form-ctl-2 dv-lvl15" style="padding: 5px 0px !important">
					<div class="col-md-8">
						<label class="col-md-12">5. Trường hợp tiếp tục hoạt động sau tạm ngừng hoạt động, kinh doanh trước thời hạn:</label>
					</div>
					<div class="col-md-4"/>
				</div>
				<div class="col-md-12" style="padding: 5px 0px 0px 10px !important">
					<div class="col-md-8">
						<label class="col-md-12">a) Thời điểm tiếp tục hoạt động sau tạm ngừng hoạt động, kinh doanh trước thời hạn: Ngày </label>
					</div>
					<div class="col-md-4">
						<label><xsl:if test="$tkchinh/kdTruocThoiHan = ''">
								</xsl:if>
								<xsl:if test="$tkchinh/kdTruocThoiHan != ''">
									<xsl:value-of select="ihtkk:stringDatetime($tkchinh/kdTruocThoiHan,'dd/mm/yyyy')"/>
						</xsl:if>
						</label>	
						
					</div>
				</div>
				<div class="col-md-16" style="padding: 5px 0px 0px 10px !important">
					<div class="col-md-8">
						<label class="col-md-12">b) Lý do tiếp tục hoạt động sau tạm ngừng hoạt động, kinh doanh trước thời hạn:</label>
					</div>
					<div class="col-md-4" style="word-wrap:break-word; ">
						<label><xsl:value-of select="$tkchinh/lyDoKDTruocTH"/></label>
					</div>
				</div>
				</xsl:if>
				</div>
				</div>
		</td></tr>
</table>
</div>
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter_24DK_TCT">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
<tr>			
			<br/>
			<br/>
            <br/>
			<br/>
			<td><span><i><b>Ghi chú:</b></i><i> Người nộp thuế là tổ chức không phải đóng dấu khi đăng ký thuế và hộ kinh doanh, cá nhân kinh doanh, cá nhân khác không cần đóng dấu.</i></span></td>
		</tr>
</xsl:template>		
</xsl:stylesheet>