<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.w3.org/1999/XSL/Transform file:///C:/Users/DUNGBN/Desktop/111.xml" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_01CPH">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
				        
						<td class="align-c"> Doanh nghiệp [ <xsl:if test="$tkchinh/Header/DoiTuong/doanhNghiep = 'true' or $tkchinh/Header/DoiTuong/doanhNghiep= '1' "> X </xsl:if>]     
                        Đơn vị sự nghiệp công lập : [<xsl:if test="$tkchinh/Header/DoiTuong/donViSuNghiep = 'true' or $tkchinh/Header/DoiTuong/donViSuNghiep = '1' "> X </xsl:if>]      
</td>  
				</tr>
				<tr/>
				 <tr/>
				<tr/>

				<tr>
					 <td colspan="4">
						Tại doanh nghiệp, đơn vị sự nghiệp: <xsl:value-of select="$tkchinh/Header/ten_DN_DVi"/>
					</td>
				</tr>
					<tr>
					<td colspan="4">
						 Mã số thuế: <xsl:value-of select="$tkchinh/Header/maSoThue"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
					<b>[01]</b> Kỳ tính: </td>
				</tr>
                <tr>
					<td class="align-c">
						 Từ <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/>
                         đến <xsl:value-of select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/>
						 </td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [x] <b>[03] </b>Bổ sung lần thứ: [ ]    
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
								<td colspan="4">
									<b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="4">
									<b>[05]</b> Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
					<tr>
						<td colspan="4">
							<br/>
							<b>[06] Tên đại lý thuế (nếu có): </b>
							<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="4">
							<b>[07]</b> Mã số thuế: 
							<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
					<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
						</td>
						<td colspan="2"> ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
						</td>
					</tr>
						</xsl:if>						
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<b>[06] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[07]</b>  Mã số thuế:
                                    </td>
								</tr>
								<tr>
						<td colspan="2">
							<b>[08] </b> Hợp đồng đại lý thuế: Số 
						</td>
						<td colspan="2"> ngày: 
						</td>
					</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter_01HT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td width="30%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
					<td colspan="1" width="25%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>

				<td colspan="1" width="45%" align="center">
				<b>NGƯỜI NỘP THUẾ hoặc  <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				
				<td>
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				
				<td>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
		
					<td class="align-c">
					
				
					<i>(Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
			
				
			</tr>
	
			<tr>
				
				<td/>
				<td/>
				<td class="align-c">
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
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 57/2022/TT-BTC ngày 16 tháng 9 năm 2022 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:call-template name="tkhaiHeader_01CPH">
			<xsl:with-param name="mauTKhai" select="'01/CPH'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="content">
				<br/>
				<div class="align-r">
					<i>Đơn vị tiền: Đồng Việt Nam</i>
				</div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c">
							<b>STT</b>
						</td>
						<td class="align-c" colspan="4">
							<b>Chỉ tiêu</b>
						</td>
						<td class="align-c">
							<b>Mã chỉ tiêu</b>
						</td>
						<td class="align-c">
							<b>Số tiền</b>
						</td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c" colspan="4">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
					</tr>
					
				 <tr>
				<td class="align-c">1</td>
				<td class="align-l" colspan="4">Tiền thu từ bán đấu giá công khai ra công chúng</td>
				<td class="align-c"><b>[09]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct09)"/></td>
			    </tr>
			    <tr>
				<td class="align-c">2</td>
				<td class="align-l" colspan="4">Tiền thu từ bán đấu giá cho các nhà đầu tư chiến lược</td>
				<td class="align-c"><b>[10]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct10)"/></td>
			    </tr>
			     <tr>
				<td class="align-c">3</td>
				<td class="align-l" colspan="4">Tiền thu từ bảo lãnh phát hành</td>
				<td class="align-c"><b>[11]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct11)"/></td>
			    </tr>
			       <tr>
				<td class="align-c">4</td>
				<td class="align-l" colspan="4">Tiền thu từ bán thỏa thuận cho các nhà đầu tư (bao gồm cả nhà đầu tư chiến lược), bán cổ phần ưu đãi cho tổ chức công đoàn, người lao động và người quản lý doanh nghiệp</td>
				<td class="align-c"><b>[12]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct12)"/></td>
			    </tr>
			    <tr>
				<td class="align-c">5</td>
				<td class="align-l" colspan="4">Tiền thu theo phương thức dựng sổ</td>
				<td class="align-c"><b>[13]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct13)"/></td>
			    </tr>
			      <tr>
				<td class="align-c">6</td>
				<td class="align-l" colspan="4">Tiền thu từ cổ phần hóa tại thời điểm chính thức chuyển thành công ty cổ phần</td>
				<td class="align-c"><b>[14]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct14)"/></td>
			    </tr>
                <tr>
                <td class="align-c">7</td>
				<td class="align-l" colspan="4">Các khoản thu khác theo quy định tại điểm h khoản 1 Điều 7 Thông tư này, gồm:</td>
				<td class="align-c"><b>[15]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
			    </tr>
                <tr> 
                 <td class="align-c">a</td>
				<td class="align-l" colspan="4">Tiền thu từ số dư dự phòng bảo hành sản phẩm, hàng hóa, công trình xây dựng không chi hết</td>
				<td class="align-c"><b>[16]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
			    </tr>
			    <tr> 
                 <td class="align-c">b</td>
				<td class="align-l" colspan="4">Tiền thu từ thu hồi, xử lý nợ và tài sản DATC có trách nhiệm khai, nộp vào ngân sách nhà nước</td>
				<td class="align-c"><b>[17]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
			    </tr>
			     <tr> 
                 <td class="align-c">c</td>
				<td class="align-l" colspan="4">Tiền thu từ khoản công nợ không tính vào giá trị doanh nghiệp cổ phần hóa của các ngân hàng thương mại và doanh nghiệp viễn thông</td>
				<td class="align-c"><b>[18]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
			    </tr>
			      <tr> 
                 <td class="align-c">8</td>
				<td class="align-l" colspan="4">Tiền thu từ khoản công nợ không tính vào giá trị doanh nghiệp cổ phần hóa của các ngân hàng thương mại và doanh nghiệp viễn thông</td>
				<td class="align-c"><b>[19]</b></td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/tongCong)"/></td>
			    </tr>
				</table>
				<br/>
				<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_01HT"/>
	<!--<div class="ghichu">
	 <div><b> <i><u>Ghi chú:</u></i></b></div><br/>
	 <div>  <i>- “Trường hợp đề nghị hoàn thuế”: Ghi rõ đề nghị hoàn trả theo quy định tại điểm, khoản, Điều của văn bản quy phạm pháp luật có liên quan; </i></div>
	 <div>  <i>- “Ghi chú” tại mục bù trừ: Ghi rõ phải nộp theo văn bản của Kiểm toán nhà nước, Thanh tra tài chính, Thanh tra chính phủ, cơ quan có thẩm quyền khác (nếu có);</i></div>  	 
	</div>-->
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>
			</div>
		</div>
	</xsl:template>
</xsl:stylesheet>