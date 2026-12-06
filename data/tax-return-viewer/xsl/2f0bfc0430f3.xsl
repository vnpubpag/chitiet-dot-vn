<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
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
	</xsl:template><xsl:template name="tkhaiHeader_04_GTGT_TT80">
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
					<td class="align-c"><xsl:if test="$tkchinh/Header/khaiRiengThuHo= 'true' ">[x]</xsl:if> <xsl:if test="$tkchinh/Header/khaiRiengThuHo= 'false' ">[ ]</xsl:if>
Khai riêng đối với khoản thu hộ do cơ quan nhà nước có thẩm quyền giao
                        </td>
                </tr>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: Lần phát sinh <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X]   <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ]   <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			
			</table>
						<br/>
						<table class="ttinnnt_table" width="100%">
						
							<tr>
								<td colspan="3">
									<b>[04] Tên người nộp thuế:</b> <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[05] </b>Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<!-- <tr>
								<td>
									<b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
								</td>
								<td colspan="2">
									<b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
								</td>
								<td>
									<b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
								</td>
								<td>
									<b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr> -->
						
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07]</b> Mã số thuế:
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<!-- <tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
									</td>
									<td>
										<b>[22]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
									</td>
									<td>
										<b>[23]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr> -->
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[06] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[07]</b> Mã số thuế:
									</td>
								</tr>
								<!-- <tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: 
                                    </td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Điện thoại: 
                                    </td>
									<td>
										<b>[22]</b> Fax:
                                    </td>
									<td>
										<b>[23]</b> E-mail:
                                    </td>
								</tr> -->
								<tr>
									<td colspan="2">
										<b>[08] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
									<td> Ngày:
                                    </td>
								</tr>
							</xsl:if>
								<tr>
								<td colspan="3">
									<b>[09]</b> Tên đơn vị phụ thuộc/địa điểm kinh doanh của hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính: 
                                    <xsl:value-of select="$tkchinh/Header/ct09"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[10]</b> Mã số thuế đơn vị phụ thuộc/Mã số địa điểm kinh doanh:
                                    <xsl:value-of select="$tkchinh/Header/ct10"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[11]</b> Địa chỉ nơi có hoạt động sản xuất kinh doanh khác tỉnh nơi đóng trụ sở chính: 
                                    <xsl:value-of select="$tkchinh/Header/ct11"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[11a]</b> Phường/xã:  
                                    <xsl:value-of select="$tkchinh/Header/ct11a_ten"/>
								</td>
								<td>
									<b>[11b]</b> Quận/Huyện:  
                                    <xsl:value-of select="$tkchinh/Header/ct11b_ten"/>
								</td>
								<td> <b>[11c] </b>Tỉnh/Thành phố:
                                    <xsl:value-of select="$tkchinh/Header/ct11c_ten"/>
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
	<xsl:variable name="ghiChuPL" select="' '"/>
		 <xsl:call-template name="tkhaiHeader_04_GTGT_TT80">
		<xsl:with-param name="mauTKhai" select="'04/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Áp dụng đối với người nộp thuế tính thuế theo phương pháp trực tiếp trên doanh thu)'"/>
	 </xsl:call-template>
		<div class="ndungtkhai_div">
		<div class="content">
		<i>(Trường hợp người nộp thuế không đánh dấu lựa chọn khai riêng đối với khoản thu hộ do cơ quan nhà nước có thẩm quyền giao thì chỉ khai thông tin nội dung A. Trường hợp người nộp thuế đánh dấu lựa chọn khai riêng đối với khoản thu hộ do cơ quan nhà nước có thẩm quyền giao thì chỉ khai thông tin nội dung B)</i>
		<div> <b>A. Khai thuế theo phương pháp trực tiếp trên doanh thu:</b> </div>	
							<br/>
		<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
		 <table class="tkhai_table">
             <tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c"><b>Nhóm ngành</b></td>
				<td class="align-c" colspan="2"><b>Doanh thu hàng hoá, dịch vụ chịu thuế suất 0% và không chịu thuế</b></td>
				<td class="align-c" colspan="2"><b>Doanh thu chịu thuế giá trị gia tăng (trừ thuế suất 0%)</b></td>
				<td class="align-c" colspan="2"><b>Thuế giá trị gia tăng phải nộp</b></td>
			 </tr>
			  <tr>
				<td class="align-c"><b>(1)</b></td>
				<td class="align-c"><b>(2)</b></td>
				<td class="align-c" colspan="2"><b>(3)</b></td>
				<td class="align-c" colspan="2"><b>(4)</b></td>
				<td class="align-c" colspan="2"><b>(5)</b></td>
			 </tr>
			 <tr>
				<td class="align-c">1</td>
				<td class="align-l">Phân phối, cung cấp hàng hoá ([23]=[22]x1%)</td>
				<td class="align-c" rowspan="5">[21]</td>
				<td class="align-r" rowspan="5"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/ct21)"/></td> 
				<td class="align-c">[22]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/PPhoiCCapHHoa/ct22)"/></td> 
				<td class="align-c">[23]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/PPhoiCCapHHoa/ct23)"/></td> 
			</tr>
			 <tr>
				<td class="align-c">2</td>
				<td class="align-l">Dịch vụ, xây dựng không bao thầu nguyên vật liệu
([25]=[24]x5%)
</td>
				<td class="align-c">[24]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DVuXDungKoBaoThauNVL/ct24)"/></td> 
				<td class="align-c">[25]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DVuXDungKoBaoThauNVL/ct25)"/></td> 
			</tr>
			 <tr>
				<td class="align-c">3</td>
				<td class="align-l">Sản xuất, vận tải, dịch vụ có gắn với hàng hoá, xây dựng có bao thầu nguyên vật liệu ([27]=[26]x3%)</td>
				<td class="align-c">[26]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HHoaXDungCoBaoThauNVL/ct26)"/></td> 
				<td class="align-c">[27]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HHoaXDungCoBaoThauNVL/ct27)"/></td> 
			</tr>
			<tr>
				<td class="align-c">4</td>
				<td class="align-l">Hoạt động kinh doanh khác ([29]=[28]x2%)</td>
				<td class="align-c">[28]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HDongKDoanhKhac/ct28)"/></td> 
				
				<td class="align-c">[29]<xsl:if test="$tkchinh/khaiRiengThuHo = 'true' or $tkchinh/khaiRiengThuHo = '1'">10%</xsl:if> <xsl:if test="$tkchinh/khaiRiengThuHo = 'false' or $tkchinh/khaiRiengThuHo = '0'">2%</xsl:if> </td>
		
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/HDongKDoanhKhac/ct29)"/></td> 
			</tr>
			<tr>
				<td class="align-c">5</td>
				<td class="align-l">Doanh thu và số thuế phải nộp ([30]=[22]+[24]+[26]+[28]; [31]=[23]+[25]+[27]+[29])</td>
				<td class="align-c">[30]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DoanhThuVaSoThuePNop/ct30)"/></td> 
				<td class="align-c">[31]</td>
				<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/DoanhThuVaSoThuePNop/ct31)"/></td> 
			</tr>
		</table>	
<div class="ghichu">			
                <div>Tổng doanh thu ([32] =[21]+[30]):
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct32 !=''">
                 <xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiThueTPPTTTDT/ct32)"/> 
                </xsl:if>
                <xsl:if test="$tkchinh/KhaiThueTPPTTTDT/ct32 =''">
                ......................................
                </xsl:if>
                Đồng Việt Nam.</div>
				
   </div>	
   
   <div> <b>B. Khai riêng đối với khoản thu hộ do cơ quan nhà nước có thẩm quyền giao:</b> </div>	<br/>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="1"><b>STT</b></td>
					        <td class="align-c" rowspan="1"><b>Khoản thu hộ</b></td>
				            <td class="align-c" rowspan="1"><b>Doanh thu chưa có thuế giá trị gia tăng</b></td>
				            <td class="align-c" rowspan="1"><b>Thuế suất</b></td>
				            <td class="align-c" rowspan="1"><b>Thuế giá trị gia tăng phải nộp</b></td>
				            </tr>
				        <tr>
				            <td class="align-c"><b>(1)</b></td>
				           <td class="align-c"><b>(2)</b></td>
				           <td class="align-c"><b>[33]</b></td>
				           <td class="align-c"><b>[34]</b></td>
				           <td class="align-c"><b>[35]= [33]x[34]</b></td>
				</tr>
				        <xsl:for-each select="$tkchinh/KhaiRiengDoiVoiKhoanThuHo/KhoanThuHoCTGTGT">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="khoanThuHoChiuThueGTGT"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct33)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct34)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct35)"/></td>
								</tr>	
								</xsl:for-each>	
								<tr>
								<td/>
								<td class="align-l">Doanh thu và số thuế phải nộp ([36]=∑[33]]; [37]=∑[35])</td>
							<td class="align-r"><b>[36]</b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiRiengDoiVoiKhoanThuHo/DoanhThuVaSoThuePhaiNop/ct36)"/></td>
								<td/>
							<td class="align-r"><b>[37]</b><xsl:value-of select="ihtkk:formatNumber($tkchinh/KhaiRiengDoiVoiKhoanThuHo/DoanhThuVaSoThuePhaiNop/ct37)"/></td>
	         				</tr>	
	         		
				        	</table>
   			
	    </div>
       </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/> 
		<div id="sigDiv"/>
</td></tr>
</table>	
	</xsl:template>		
</xsl:stylesheet>