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
	<!--start phu luc 03_1A_TNDN TT80-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_1A_TNDN">	
			<xsl:variable name="pl03-1a_tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_1A_TNDN"/>
			<xsl:call-template name="tkhaiHeader-pluc-03-1a-tndn-tt80">
		<xsl:with-param name="mauTKhai" select="'03-1A/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH'"/>
<xsl:with-param name="tenPL1" select="'Áp dụng đối với ngành sản xuất, thương mại, dịch vụ (trừ công ty an ninh, quốc phòng)'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>			
					<div class="ndungtkhai_div">	
					<div class="content">
						<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
						<table class="tkhai_table">
							 <tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Chỉ tiêu</b></td>
							   <td class="align-c"><b>Mã chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
							 </tr>
							 <tr>
							   <td class="align-c"><i>(1)</i></td>
							   <td class="align-c"><i>(2)</i></td>
							   <td class="align-c"><i>(3)</i></td>
							   <td class="align-c"><i>(4)</i></td>
							 </tr>
							 <tr>
							   <td/>
							   <td class="align-l"><b>Kết quả kinh doanh ghi nhận theo báo cáo tài chính:</b></td>
							   <td/>
							   <td/>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>1</b></td>
							   <td class="align-l"><b>Doanh thu bán hàng và cung cấp dịch vụ</b></td>
							   <td class="align-c"><b>[04]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct04"/></b></td>
							 </tr>  
							 <tr>
							   <td/>
							   <td class="align-l">Trong đó: - Doanh thu bán hàng hoá, dịch vụ xuất khẩu</td>
							   <td class="align-c">[05]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct05"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>2</b></td>
							   <td class="align-l"><b>Các khoản giảm trừ doanh thu ([06]=[07]+[08]+[09])</b></td>
							   <td class="align-c"><b>[06]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct06"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c">a</td>
							   <td class="align-l">Chiết khấu thương mại</td>
							   <td class="align-c">[07]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct07"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">b</td>
							   <td class="align-l">Giảm giá hàng bán</td>
							   <td class="align-c">[08]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct08"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">c</td>
							   <td class="align-l">Giá trị hàng bán bị trả lại</td>
							   <td class="align-c">[09]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct09"/></td>
							 </tr>   
							 <tr>
							   <td class="align-c"><b>3</b></td>
							   <td class="align-l"><b>Doanh thu hoạt động tài chính</b></td>
							   <td class="align-c"><b>[10]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct10"/></b></td>
							 </tr>  
							 <tr>
							   <td/>
							   <td class="align-l">Trong đó: Doanh thu từ lãi tiền gửi</td>
							   <td class="align-c">[11]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct11"/></td>
							 </tr>
							 <tr>
							   <td class="align-c"><b>4</b></td>
							   <td class="align-l"><b>Chi phí sản xuất, kinh doanh hàng hoá, dịch vụ ([12]=[13]+[14]+[15])</b></td>
							   <td class="align-c"><b>[12]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct12"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c">a</td>
								<td class="align-l">Giá vốn hàng bán</td>
							   <td class="align-c">[13]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct13"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">b</td>
							   <td class="align-l">Chi phí bán hàng</td>
							   <td class="align-c">[14]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct14"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c">c</td>
							   <td class="align-l">Chi phí quản lý doanh nghiệp</td>
							   <td class="align-c">[15]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct15"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>5</b></td>
							   <td class="align-l"><b>Chi phí tài chính</b></td>
							   <td class="align-c"><b>[16]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct16"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"/>
							   <td class="align-l">Trong đó: Chi phí lãi tiền vay</td>
							   <td class="align-c">[17]</td>
							   <td class="number align-r"><xsl:value-of select="$pl03-1a_tndn/ct17"/></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>6</b></td>
							   <td class="align-l"><b>Lợi nhuận thuần từ hoạt động kinh doanh([18]=[04]-[06]+[10]-[12]-[16])</b></td>
							   <td class="align-c"><b>[18]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct18"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>7</b></td>
							   <td class="align-l"><b>Thu nhập khác</b></td>
							   <td class="align-c"><b>[19]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct19"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>8</b></td>
							   <td class="align-l"><b>Chi phí khác</b></td>
							   <td class="align-c"><b>[20]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct20"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>9</b></td>
							   <td class="align-l"><b>Lợi nhuận khác ([21]=[19]-[20])</b></td>
							   <td class="align-c"><b>[21]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct21"/></b></td>
							 </tr>  
							 <tr>
							   <td class="align-c"><b>10</b></td>
							   <td class="align-l"><b>Tổng lợi nhuận kế toán trước thuế thu nhập doanh nghiệp ([22]=[18]+[21])</b></td>
							   <td class="align-c"><b>[22]</b></td>
							   <td class="number align-r"><b><xsl:value-of select="$pl03-1a_tndn/ct22"/></b></td>
							 </tr>  
						   </table>
					  </div>
					</div>
	<table style="page-break-inside: avoid;width:100%">
<tr>
<td>				
			<xsl:call-template name="tkhaiFooter"/>	
			<div>_____________________</div>
			<div><i><b><u>Ghi chú:</u></b> Số liệu chỉ tiêu [22] được tổng hợp vào chỉ tiêu A1 của Tờ khai 03/TNDN</i></div>
			<div id="sigDiv"/>
</td>
</tr>
</table>		
		</xsl:if>
<!--end phu luc 03_1A_TNDN-->	

	   
	</xsl:template>		
</xsl:stylesheet>