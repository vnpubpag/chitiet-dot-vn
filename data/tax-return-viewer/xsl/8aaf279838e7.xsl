<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc-03-1a-tndn-tt80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[02] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						<b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
<!--start phu luc PL03_6A_TNDN-->
	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_6_TNDN">	
	<xsl:variable name="pl03-6-tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_6_TNDN"/>
	<xsl:call-template name="tkhaiHeader-pluc-03-1a-tndn-tt80">
		<xsl:with-param name="mauTKhai" select="'03-6/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO TRÍCH LẬP, SỬ DỤNG QUỸ KHOA HỌC VÀ CÔNG NGHỆ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>				
					<div class="ndungtkhai_div">	
					<div class="content">
							<div class="align-l"><b>I. Xác định số trích lập Quỹ phát triển khoa học và công nghệ trong kỳ tính thuế:</b></div>          
							<div class="align-l"><b>[04]</b> Mức trích lập (%): <xsl:value-of select="ihtkk:formatNumber($pl03-6-tndn/ct04)"/></div>
							<div class="align-l"><b>[05]</b> Số tiền trích lập: <xsl:value-of select="ihtkk:formatNumber($pl03-6-tndn/ct05)"/> Đồng Việt Nam</div>
						    <div class="align-l"><b>II. Theo dõi việc điều chuyển, sử dụng Quỹ phát triển khoa học và công nghệ các kỳ tính thuế trước và kỳ này:</b></div>          
  							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						<table class="tkhai_table">
						    <tr>
						       <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Năm trích lập</b></td>
							   <td class="align-c"><b>Mức trích lập trong kỳ tính thuế</b></td>
							   <td class="align-c"><b>Số tiền trích lập trong kỳ tính thuế</b></td>
							   <td class="align-c"><b>Số nhận điều chuyển trong kỳ tính thuế</b></td>
							   <td class="align-c"><b>Số điều chuyển trong kỳ tính thuế</b></td>     
							   <td class="align-c"><b>Số tiền đã sử dụng trong kỳ tính thuế trước</b></td>
							   <td class="align-c"><b>Số tiền đã sử dụng trong kỳ tính thuế này</b></td>
							   <td class="align-c"><b> Số tiền được chuyển sang các kỳ tính thuế sau</b></td>
						   </tr>
						   <tr>
						      <td class="align-c"><i>(1)</i></td>
						      <td class="align-c"><i>(2)</i></td>
						      <td class="align-c"><i>(3)</i></td>
						      <td class="align-c"><i>(4)</i></td>
						      <td class="align-c"><i>(5)</i></td>
						      <td class="align-c"><i>(6)</i></td>
   						      <td class="align-c"><i>(7)</i></td>
							  <td class="align-c"><i>(6)</i></td>
							  <td class="align-c"><i>(9)=(4)+(5)-(6)-(7)-(8)</i></td>
						   </tr>
						   <xsl:for-each select="$pl03-6-tndn/theoDoiQuy">
						   	    <xsl:variable name="currentRows" select="position()"/>
						<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-c"><xsl:value-of select="ct2"/></td>
							 <td class="number align-r"><xsl:value-of select="ct3"/></td>
							 <td class="number align-r"><xsl:value-of select="ct4"/></td>
							 <td class="number align-r"><xsl:value-of select="ct5"/></td>
							 <td class="number align-r"><xsl:value-of select="ct6"/></td>
							 <td class="number align-r"><xsl:value-of select="ct7"/></td>
							 <td class="number align-r"><xsl:value-of select="ct8"/></td>
							 <td class="number align-r"><xsl:value-of select="ct9"/></td>
							</tr>
							</xsl:for-each>
						<tr>
							 <td colspan="2" class="align-c"><b>Tổng cộng</b></td>
							 <td/>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong4"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong5"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong6"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong7"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong8"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong9"/></b></td>
							</tr>
						   </table>
							
							<div class="align-l"><b>III. Xử lý Quỹ khi doanh nghiệp không sử dụng, sử dụng không hết và sử dụng không đúng mục đích</b></div>          
  							<!-- <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div> -->
						<table class="tkhai_table">
						    <tr>
						       <td class="align-c" rowspan="2"><b>STT</b></td>
							   <td class="align-c" rowspan="2"><b>Năm trích lập</b></td>
							   <td class="align-c" rowspan="2"><b>Mức trích lập trong kỳ tính thuế</b></td>
							   <td class="align-c" rowspan="2"><b>Số tiền trích lập trong kỳ tính thuế</b></td>
							   <td class="align-c" rowspan="2"><b>Số nhận điều chuyển trong kỳ tính thuế</b></td>
							   <td class="align-c" rowspan="2"><b>Số điều chuyển trong kỳ tính thuế</b></td>     
							   <td class="align-c" rowspan="2"><b>Số tiền đã sử dụng</b></td>
							   <td class="align-c" rowspan="2"><b>Số tiền đã nộp về Quỹ phát triển KHCN</b></td>
							   <td class="align-c" colspan="2"><b>Xử lý Quỹ khi doanh nghiệp không sử dụng, sử dụng không hết và sử dụng không đúng mục đích </b></td>
							   <td class="align-c" rowspan="2"><b>Thuế suất thuế TNDN (%)</b></td>
							   <td class="align-c" rowspan="2"><b>Thuế TNDN phải nộp</b></td>
							   <td class="align-c" colspan="2"><b>Tiền lãi phải nộp</b></td>
							   <td class="align-c" rowspan="2"><b>Tổng số tiền phải nộp</b></td>
						   </tr>
						   <tr>
						      <td class="align-c"><b>Số tiền Quỹ còn lại do sử dụng không hết 70% số quỹ đã trích lập</b></td>
						      <td class="align-c"><b>Số tiền Quỹ sử dụng không đúng mục đích</b></td>
							  <td class="align-c"><b>Do sử dụng không hết 70% số quỹ đã trích lập</b></td>
							  <td class="align-c"><b>Do sử dụng không đúng mục đích</b></td>
						   </tr>
						   <tr>
						      <td class="align-c"><i>(1)</i></td>
						      <td class="align-c"><i>(2)</i></td>
							  <td class="align-c"><i>(3)</i></td>
							  <td class="align-c"><i>(4)</i></td>
							  <td class="align-c"><i>(5)</i></td>
							  <td class="align-c"><i>(6)</i></td>
							  <td class="align-c"><i>(7)</i></td>
							  <td class="align-c"><i>(8)</i></td>
							  <td class="align-c"><i>(9)</i></td>
							  <td class="align-c"><i>(10)</i></td>
							  <td class="align-c"><i>(11)</i></td>
							  <td class="align-c"><i>(12)</i></td>
							  <td class="align-c"><i>(13)</i></td>
							  <td class="align-c"><i>(14)</i></td>
							  <td class="align-c"><i>(15)</i></td>
						   </tr>
						   <xsl:for-each select="$pl03-6-tndn/xuLyQuy">
						   	    <xsl:variable name="currentRows" select="position()"/>
						<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-c"><xsl:value-of select="ct2"/></td>
							 <td class="number align-r"><xsl:value-of select="ct3"/></td>
							 <td class="number align-r"><xsl:value-of select="ct4"/></td>
							 <td class="number align-r"><xsl:value-of select="ct5"/></td>
							 <td class="number align-r"><xsl:value-of select="ct6"/></td>
							 <td class="number align-r"><xsl:value-of select="ct7"/></td>
							 <td class="number align-r"><xsl:value-of select="ct8"/></td>
							 <td class="number align-r"><xsl:value-of select="ct9"/></td>
							 <td class="number align-r"><xsl:value-of select="ct10"/></td>
							 <td class="number align-r"><xsl:value-of select="ct11"/></td>
							 <td class="number align-r"><xsl:value-of select="ct12"/></td>
							 <td class="number align-r"><xsl:value-of select="ct13"/></td>
							 <td class="number align-r"><xsl:value-of select="ct14"/></td>
							 <td class="number align-r"><xsl:value-of select="ct15"/></td>
							</tr>
							</xsl:for-each>
						<tr>
							 <td colspan="2" class="align-c"><b>Tổng cộng</b></td>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong_13"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong_14"/></b></td>
							 <td class="align-r"><b class="number"><xsl:value-of select="$pl03-6-tndn/tong06"/></b></td>
							</tr>
						   </table>
                       </div>
					</div>
							<table style="page-break-inside: avoid;width:100%">
<tr>
<td>								
			<xsl:call-template name="tkhaiFooter"/>	
			<div><b>_________________</b></div>
			<div><b><u><i>Ghi chú</i></u></b></div>
			<div><i>1. TNDN: Thu nhập doanh nghiệp;</i></div>
			<div><i>2. Số liệu chỉ tiêu [05] tổng hợp vào chỉ tiêu C5, D4 của tờ khai 03/TNDN;</i></div>
			<div><i>3. Số liệu chỉ tiêu [06] tổng hợp vào chỉ tiêu E6 của tờ khai 03/TNDN.</i></div>
							<div id="sigDiv"/>
</td>
</tr>
</table>				
		</xsl:if>
<!--end phu luc PL03_6_TNDN-->
	</xsl:template>		
</xsl:stylesheet>