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
<!-- Phụ lục PL 03-4/TNDN -->
	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_4_TNDN">	
		<xsl:variable name="pl03-4-tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_4_TNDN"/>
			<xsl:call-template name="tkhaiHeader-pluc-03-1a-tndn-tt80">
		<xsl:with-param name="mauTKhai" select="'03-4/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
        <xsl:with-param name="tenPL" select="'THUẾ THU NHẬP DOANH NGHIỆP ĐÃ NỘP Ở NƯỚC NGOÀI'"/> 
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
						<table class="tkhai_table">
							<tr>
							   <td class="align-c" rowspan="2"><b>STT</b></td>
							   <td class="align-c" rowspan="2"><b>Tên và địa chỉ của Người nộp thuế khấu trừ thuế ở nước ngoài</b></td>
							   <td class="align-c" rowspan="2"><b>Địa chỉ của NNT khấu trừ thuế ở nước ngoài</b></td>
							   <td class="align-c" rowspan="2"><b>Quốc gia</b></td>
							   <td class="align-c" rowspan="2"><b>Thu nhập nhận được ở nước ngoài</b></td>
							   <td class="align-c" rowspan="2"><b>Thuế thu nhập đã nộp ở nước ngoài cho phần thu nhập nhận đuợc </b></td>
							   <td class="align-c" rowspan="2"><b>Thu nhập chịu thuế theo Luật thuế TNDN </b></td>
   							   <td class="align-c" colspan="3"><b>Xác định thuế thu nhập đã nộp ở nước ngoài được trừ </b></td>
							</tr>
							<tr>
                               <td class="align-c"><b>Thuế suất thuế TNDN (%)</b></td>
                               <td class="align-c"><b>Số thuế phải nộp theo Luật thuế TNDN</b></td>
                               <td class="align-c"><b>Số thuế đã nộp ở nước ngoài được trừ</b></td>
							</tr>
                            <tr>
								<td class="align-c"><i>(1)</i></td>
								<td class="align-c"><i>(2a)</i></td>
								<td class="align-c"><i>(2b)</i></td>
								<td class="align-c"><i>(2c)</i></td>
								<td class="align-c"><i>(3)</i></td>
								<td class="align-c"><i>(4)</i></td>
								<td class="align-c"><i>(5)= (3)+(4)</i></td>
								<td class="align-c"><i>(6)</i></td>
								<td class="align-c"><i>(7)= (5)x(6)</i></td>
								<td class="align-c"><i>(8)</i></td>
							</tr>
							<xsl:for-each select="$pl03-4-tndn/ChiTiet_Pluc">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct2a"/></td>
							  <td class="align-l"><xsl:value-of select="ct2b"/></td>
							  <td class="align-l"><xsl:value-of select="ct2c_ten"/></td>
							  <td class="number align-r"><xsl:value-of select="ct3"/></td>
      						  <td class="number align-r"><xsl:value-of select="ct4"/></td>
							  <td class="number align-r"><xsl:value-of select="ct5"/></td>
							  <td class="number align-r"><xsl:value-of select="ct6"/></td>
      						  <td class="number align-r"><xsl:value-of select="ct7"/></td>
                              <td class="number align-r"><xsl:value-of select="ct8"/></td>      						  
							  </tr>
							</xsl:for-each>
						    <tr>
						        <td/>
						        <td class="align-c" colspan="3"><b>Tổng cộng</b></td>
						        <td/>
						        <td/>
								<td/>
								<td/>
						        <td/>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4-tndn/tong04"/></b></td>
						    </tr> 
					</table>  
		      </div>
			</div>
					<table style="page-break-inside: avoid;width:100%">
<tr>
<td>					
			<xsl:call-template name="tkhaiFooter"/>	
			<div>- Tài liệu đính kèm gồm:</div>
			<div>+ Bản chụp Tờ khai thuế thu nhập ở nước ngoài có xác nhận của người nộp thuế;</div>
			<div>+ Bản chụp chứng từ nộp thuế ở nước ngoài có xác nhận của người nộp thuế hoặc bản gốc xác nhận của cơ quan thuế nước ngoài về số thuế đã nộp hoặc bản chụp chứng từ có giá trị tương đương có xác nhận của người nộp thuế.</div>
			<div><i><u><b>Ghi chú:</b></u> - TNDN: Thu nhập doanh nghiệp;</i></div>
			<div><i>- Số liệu chỉ tiêu [04] được tổng hợp vào chỉ tiêu C16 của Tờ khai 03/TNDN.</i></div>
							<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
<!-- Kết thúc PL 03-4/TNDN -->
	   
	</xsl:template>		
</xsl:stylesheet>