<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc-03-3b-tndn-tt80">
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
						<b>Phụ lục</b>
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
				<!-- <tr>
             				  <td class="align-c"><xsl:if test="$pl03-3a_tndn/duAn = 'true' "> [x] </xsl:if> 
             				   <xsl:if test="$pl03-3a_tndn/duAn = 'false'">[]</xsl:if>	<xsl:if test="$pl03-3a_tndn/duAn = '1'"> [x]</xsl:if> <xsl:if test="$pl03-3a_tndn/duAn = '0'">[]</xsl:if> Dự án đầu tư - kinh doanh nhà ở xã hội</td>
			    </tr> -->
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> Từ <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/>  đến <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>) 
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05] </b>Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<b>[06] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07] </b>Mã số thuế: 
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<b>[06] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07] </b>Mã số thuế: 
									</td>
								</tr>
								<tr>
									<td>
										<b>[08] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
									<td colspan="2"> Ngày: 
                                    </td>
								</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-03TNDN-TT80">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="35%"/>
				<td width="40%" class="align-c">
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
				<td width="35%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="40%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="40%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td width="40%" class="align-c">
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
<!--start phu luc PL03_3B_TNDN-->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_3B_TNDN">	
			<xsl:variable name="pl03-3b-tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_03_3B_TNDN"/>
				<xsl:call-template name="tkhaiHeader-pluc-03-3b-tndn-tt80">
		<xsl:with-param name="mauTKhai" select="'03-3B/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'THUẾ THU NHẬP DOANH NGHIỆP ĐƯỢC ƯU ĐÃI'"/>
       <xsl:with-param name="tenPL1" select="'Đối với cơ sở kinh doanh đầu tư mở rộng quy mô, nâng cao công suất, đổi mới công nghệ sản xuất (dự án đầu tư mở rộng)'"/>
		<xsl:with-param name="ghiChuPL" select="'(Kê khai theo từng tỉnh nơi người nộp thuế có trụ sở chính, đơn vị phụ thuộc/địa điểm kinh doanh khác tỉnh có thu nhập được hưởng ưu đãi  đồng thời nộp Phụ lục này kèm tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN tại trụ sở chính)'"/>
		</xsl:call-template>				
		<xsl:for-each select="$pl03-3b-tndn/NoiDungPL03_3B">
		<xsl:variable name="currentRowsParent" select="position()"/>
		<xsl:if test="$currentRowsParent &gt; 1 ">
		<br/>____________________________________________________________________________________________________________________________________________________________________________________
		<br/>
		</xsl:if>
		    <table>
				<br/>
				<table>
					<tr>
						<td colspan="3">
							<b>[09]</b> Địa phương nơi có đơn vị phụ thuộc/địa điểm kinh doanh có thu nhập được hưởng ưu đãi khác tỉnh nơi đóng trụ sở chính:
						</td>
					</tr>
					<tr>
						<td>
							<b>[09a]</b> Xã phường: <xsl:value-of select="ct09a_ten"/>
						</td>
						<td>
							<b>[09b]</b> Quận/huyện: <xsl:value-of select="ct09b_ten"/>
						</td>
						<td>
							<b>[09c]</b> Tỉnh/Thành phố: <xsl:value-of select="ct09c_ten"/>
						</td>
					</tr>
				</table>	
				<div class="ndungtkhai_div">	
					<div class="content">
					<tr>
						<td class="align-l"><b> A. Xác định ưu đãi thuế thu nhập doanh nghiệp của người nộp thuế tại trụ sở chính, đơn vị phụ thuộc/địa điểm kinh doanh khác tỉnh</b> </td>
					</tr>
					<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		            <table>	
					    <table class="tkhai_table">
						   <tr>
							   <td rowspan="3" class="align-c">STT</td>
							   <td rowspan="3" class="align-c">Tên NNT, đơn vị  phụ thuộc, địa điểm kinh doanh</td>
							   <td rowspan="3" class="align-c">Mã số thuế NNT, đơn vị phụ thuộc, mã địa điểm kinh doanh</td>
							   <td rowspan="3" class="align-c">Cơ quan thuế quản lý NNT, đơn vị phụ thuộc, địa điểm kinh doanh</td>
							   <td colspan="5" class="align-c">Thông tin dự án đầu tư</td>
							   <td colspan="4" class="align-c">Xác định thời gian ưu đãi</td>
							   <td colspan="4" class="align-c">Kết quả kinh doanh của hoạt động được hưởng ưu đãi</td>
							   <td colspan="5" class="align-c">Xác định số thuế được ưu đãi thuế suất</td>
							   <td colspan="3" class="align-c">Xác định số thuế được miễn, giảm</td>
							   <td rowspan="3" class="align-c">Tổng số thuế được ưu đãi</td>
						   </tr>
						   <tr>
							   <td rowspan="2" class="align-c">Điều kiện được hưởng ưu đãi thuế</td>
							   <td rowspan="2" class="align-c">Tên dự án đầu tư</td>
							   <td rowspan="2" class="align-c">Mã dự án đầu tư (nếu có)</td>
							   <td rowspan="2" class="align-c">Tiêu chí đáp ứng dự án đầu tư mở rộng</td>
							   <td rowspan="2" class="align-c">Lĩnh vực hoạt động</td>
							   <td colspan="2" class="align-c">Ưu đãi thuế suất</td>
							   <td colspan="2" class="align-c">Miễn giảm thuế</td>
							   <td rowspan="2" class="align-c">Doanh thu tính thuế</td>
							   <td rowspan="2" class="align-c">Chi phí tính thuế</td>
							   <td rowspan="2" class="align-c">Thu nhập miễn thuế</td>
							   <td rowspan="2" class="align-c">Chuyển lỗ và bù trừ lãi, lỗ</td>
							   <td rowspan="2" class="align-c">TNTT được hưởng ưu đãi</td>
							   <td rowspan="2" class="align-c">Thuế suất ưu đãi (%)</td>
							   <td rowspan="2" class="align-c">Thuế TNDN phải nộp theo thuế suất phổ thông</td>
							   <td rowspan="2" class="align-c">Số thuế TNDN tính theo thuế suất ưu đãi</td>
							   <td rowspan="2" class="align-c">Số thuế chênh lệch do áp dụng thuế suất ưu đãi</td>
							   <td rowspan="2" class="align-c">Tỷ lệ giảm thuế</td>
							   <td rowspan="2" class="align-c">Số thuế được miễn</td>
							   <td rowspan="2" class="align-c">Số thuế được giảm</td>
						   </tr>
						   <tr>
							   <td class="align-c">Số năm</td>
							   <td class="align-c">Từ năm</td>
							   <td class="align-c">Số năm</td>
							   <td class="align-c">Từ năm</td>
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
							   <td class="align-c"><i>(16)</i></td>
							   <td class="align-c"><i>(17)</i></td>
							   <td class="align-c"><i>(18)</i></td>
							   <td class="align-c"><i>(19)</i></td>
							   <td class="align-c"><i>(20)</i></td>
							   <td class="align-c"><i>(21)</i></td>
							   <td class="align-c"><i>(22)</i></td>
							   <td class="align-c"><i>(23)</i></td>
							   <td class="align-c"><i>(24)</i></td>
							   <td class="align-c"><i>(25)</i></td>
							   <td class="align-c"><i>(26)=(22)+ (24)+(25)</i></td>
						    </tr>
						    <xsl:for-each select="thueTNDN_uuDai/ChiTiet_Pluc">
							
								<xsl:variable name="currentRows" select="position()"/>
							   <tr>
								   <td class="align-c"><xsl:value-of select="$currentRows"/></td>
								   <td class="align-l"><xsl:value-of select="ct2"/></td>
								   <td class="align-c"><xsl:value-of select="ct3"/></td>
								   <td class="align-l"><xsl:value-of select="ct4_ten"/></td>
								   <td class="align-l"><xsl:value-of select="ct5_ten"/></td>
								   <td class="align-l"><xsl:value-of select="ct6"/></td>
								   <td class="align-c"><xsl:value-of select="ct7"/></td>
								   <td class="align-c"><xsl:value-of select="ct8_ten"/></td>
								   <td class="align-c"><xsl:value-of select="ct9_ten"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
								   <td class="align-r"><xsl:value-of select="ct11"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct12)"/></td>
								   <td class="align-r"><xsl:value-of select="ct13"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct14)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct15)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct16)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct17)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct18)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct19)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct20)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct21)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct22)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct23)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct24)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct25)"/></td>
								   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct26)"/></td>
							   </tr>
							</xsl:for-each>   
							   <tr>
									<td/>
									<td/>
									<td/>
									<td/>
									<td class="align-c" colspan="2"><b>Tổng cộng</b></td>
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
									<td/>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(thueTNDN_uuDai/tong10)"/></b></td>
									<td/>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(thueTNDN_uuDai/tong11)"/></b></td>
									<td/>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(thueTNDN_uuDai/tong12)"/></b></td>
									<td/>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(thueTNDN_uuDai/tong13)"/></b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(thueTNDN_uuDai/tong14)"/></b></td>
									<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(thueTNDN_uuDai/tong15)"/></b></td>
							    </tr>
					    </table>
				       <br/>
				    </table>
					<tr>
						<td class="align-l"><b> B. Xác định số thuế TNDN phải nộp của hoạt động được hưởng ưu đãi thuế TNDN của đơn vị phụ thuộc/địa điểm kinh doanh khác tỉnh</b> </td>
					</tr>
						<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		            <table>	
					    <table class="tkhai_table">
						   <tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Tên chỉ tiêu</b></td>
							   <td class="align-c"><b>Mã chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
						   </tr>
						   <tr>
							   <td class="align-c">1</td>
							   <td class="align-l">Thuế TNDN phải nộp của hoạt động được hưởng ưu đãi thuế TNDN (<b>[16]=[11]-[15]</b>)</td>
							   <td class="align-c"><b>[16]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNDN_phaiNop/ct16)"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">2</td>
							   <td class="align-l">Thuế TNDN nộp thừa kỳ trước chuyển sang kỳ này</td>
							   <td class="align-c"><b>[17]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNDN_phaiNop/ct17)"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">3</td>
							   <td class="align-l">Thuế TNDN đã tạm nộp trong năm</td>
							   <td class="align-c"><b>[18]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNDN_phaiNop/ct18)"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">4</td>
							   <td class="align-l">Chênh lệch giữa số thuế phải nộp và số thuế đã tạm nộp trong năm (<b>[19]=[16]-[18]</b>)</td>
							   <td class="align-c"><b>[19]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNDN_phaiNop/ct19)"/></td>
						   </tr>
						   <tr>
							   <td class="align-c">5</td>
							   <td class="align-l">Thuế TNDN còn phải nộp (<b>[20]=[16]-[17]-[18]</b>)</td>
							   <td class="align-c"><b>[20]</b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thueTNDN_phaiNop/ct20)"/></td>
						   </tr>
					    </table>
				    </table>
					</div>
				</div>
			</table>
		</xsl:for-each>
					<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		
			<xsl:call-template name="tkhaiFooter-03TNDN-TT80"/>	
			<div><i><u><b>Ghi chú:</b></u></i></div>
			<div><i>1. NNT kê khai Phụ lục này theo từng tỉnh/thành phố nơi người nộp thuế có đơn vị phụ thuộc/địa điểm kinh doanh khác tỉnh có thu nhập được hưởng ưu đãi, đồng thời nộp Phụ lục này kèm tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN khi kê khai tại trụ sở chính.</i></div>
			<div><i>2. TNDN: Thu nhập doanh nghiệp;</i></div>
			<div><i>3. Số liệu chỉ tiêu [12] tổng hợp vào chỉ tiêu C11 của tờ khai 03/TNDN;</i></div>
			<div><i>4. Số liệu chỉ tiêu [13] tổng hợp vào chỉ tiêu C12 của tờ khai 03/TNDN;</i></div>
			<div><i>5. Số liệu chỉ tiêu [14] tổng hợp vào chỉ tiêu C13 của tờ khai 03/TNDN;</i></div>
			<div><i>6. NNT không phải kê khai mục B nếu hoạt động được hưởng ưu đãi thuế TNDN của trụ sở chính.</i></div>
			<div><i>7. Chỉ tiêu [09a], [09b], [09c]: Khai thông tin của đơn vị phụ thuộc, địa điểm kinh doanh khác tỉnh có thu nhập được hưởng ưu đãi theo quy định tại điểm h khoản 1 Điều 11 Nghị định số 126/2020/NĐ-CP ngày 19/10/2020 của Chính phủ. Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh đóng trên nhiều địa bàn cấp huyện do Cục Thuế quản lý thì chọn 1 đơn vị đại diện để kê khai vào chỉ tiêu này. Trường hợp có nhiều đơn vị phụ thuộc, địa điểm kinh doanh do Chi cục Thuế khu vực quản lý thì chọn 1 đơn vị đại diện cho địa bàn cấp huyện do Chi cục Thuế khu vực quản lý để kê khai vào chỉ tiêu này.</i></div>
						<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
<!--end phu luc PL03_3B_TNDN-->
	   
	</xsl:template>		
</xsl:stylesheet>