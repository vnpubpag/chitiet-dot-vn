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
<!--start phu luc PL03_2_TNDN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_2_TNDN">	
			<xsl:variable name="pl03-2-tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_2_TNDN"/>
			<xsl:call-template name="tkhaiHeader-pluc-03-1a-tndn-tt80">
		<xsl:with-param name="mauTKhai" select="'03-2/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'CHUYỂN LỖ'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>			
					<div class="ndungtkhai_div">	
						<div class="content">
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
							<table class="tkhai_table">
							   <tr>
   								   <td class="align-c"><b>STT</b></td>
								   <td class="align-c"><b>Năm phát sinh lỗ</b></td>
								   <td class="align-c"><b>Số lỗ phát sinh</b></td>
								   <td class="align-c"><b>Số lỗ đã chuyển trong các kỳ tính thuế trước</b></td>
								   <td class="align-c"><b>Số lỗ được chuyển trong kỳ tính thuế này</b></td>
								   <td class="align-c"><b>Số lỗ còn được chuyển sang các kỳ tính thuế sau</b></td>
							   </tr>
							   <tr>
								   <td class="align-c">(1)</td>
								   <td class="align-c">(2)</td>
								   <td class="align-c">(3)</td>
								   <td class="align-c">(4)</td>
								   <td class="align-c">(5)</td>
								   <td class="align-c">(6)</td>								   
							   </tr>
						       <tr>
						         <td class="align-c"><b>I</b></td>
							     <td colspan="5" class="align-l"><b>Lỗ của hoạt động sản xuất kinh doanh được chuyển trong kỳ</b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">1</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu1/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu1/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu1/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu1/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu1/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">2</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu2/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu2/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu2/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu2/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu2/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">3</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu3/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu3/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu3/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu3/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu3/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">4</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu4/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu4/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu4/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu4/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu4/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">5</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu5/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu5/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu5/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu5/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_HDSXKD/BangChiTietSoLo/noiDungNamThu5/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
									<td/>
									<td class="align-c" colspan="3"><b>Tổng cộng</b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl03-2-tndn/Lo_HDSXKD/tongCong)"/></b></td>
									<td/>
								</tr>
							   <tr>
						         <td class="align-c"><b>II</b></td>
							     <td colspan="5" class="align-l"><b>Lỗ của hoạt động chuyển nhượng bất động sản được chuyển trong kỳ</b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">1</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu1/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu1/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu1/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu1/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu1/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">2</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu2/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu2/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu2/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu2/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu2/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">3</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu3/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu3/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu3/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu3/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu3/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">4</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu4/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu4/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu4/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu4/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu4/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
						         <td class="align-c">5</td>
							     <td class="align-c"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu5/ct2"/></b></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu5/ct3"/></td>
   							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu5/ct4"/></td>
							     <td class="number align-r"><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu5/ct5"/></td>
							     <td class="number align-r"><b><xsl:value-of select="$pl03-2-tndn/Lo_CNBDS/BangChiTietSoLo/noiDungNamThu5/ct6"/></b></td>							        							     
							   </tr>
							   <tr>
									<td/>
									<td class="align-c" colspan="3"><b>Tổng cộng</b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl03-2-tndn/Lo_CNBDS/tongCong)"/></b></td>
									<td/>
								</tr>
							   </table>
					   	</div>
					</div>
		<table style="page-break-inside: avoid;width:100%">
<tr>
<td>							
			<xsl:call-template name="tkhaiFooter"/>	
			<div><i><u><b>Ghi chú:</b></u></i></div>
			<div><i>- Số liệu chỉ tiêu [04] được tổng hợp vào chỉ tiêu C3a của Tờ khai 03/TNDN;</i></div>
			<div><i>- Số liệu chỉ tiêu [05] được tổng hợp vào chỉ tiêu D2 của Tờ khai 03/TNDN.</i></div>
			<div id="sigDiv"/>
</td>
</tr>
</table>				
		</xsl:if>
<!--end phu luc PL03_2_TNDN-->
	</xsl:template>		
</xsl:stylesheet>